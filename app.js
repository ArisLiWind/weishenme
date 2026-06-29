const types = {
  why: {
    index: 0,
    prefix: "为什么",
    suffix: "？",
    sample: "",
    hint: "原因不是一个点，而是一条会互相增强的链。",
  },
  whatif: {
    index: 1,
    prefix: "如果",
    suffix: "呢？",
    sample: "",
    hint: "把 A 与 B 放到同一张桌面上比较。",
  },
  how: {
    index: 2,
    prefix: "怎么做",
    suffix: "？",
    sample: "",
    hint: "找到关键要素，再把它们排成行动顺序。",
  },
};

const slider = document.querySelector(".type-slider");
const typeButtons = [...document.querySelectorAll(".type-option")];
const prefixText = document.querySelector("#prefixText");
const suffixText = document.querySelector("#suffixText");
const questionInput = document.querySelector("#questionInput");
const confirmButton = document.querySelector("#confirmButton");
const questionCard = document.querySelector("#questionCard");
const analysisBack = document.querySelector("#analysisBack");
const frontHint = document.querySelector("#frontHint");
const navItems = [...document.querySelectorAll(".nav-item")];
const panels = {
  notifications: document.querySelector(".notifications-panel"),
  user: document.querySelector(".user-panel"),
};

let activeType = "why";

function setType(type) {
  activeType = type;
  const config = types[type];
  slider.dataset.index = String(config.index);
  prefixText.textContent = config.prefix;
  suffixText.textContent = config.suffix;
  questionInput.value = config.sample;
  frontHint.textContent = config.hint;
  questionCard.classList.remove("is-flipped");

  typeButtons.forEach((button) => {
    const isActive = button.dataset.type === type;
    button.classList.toggle("is-active", isActive);
    button.setAttribute("aria-selected", String(isActive));
  });
}

function escapeHtml(value) {
  return value.replace(/[&<>"']/g, (char) => {
    const map = {
      "&": "&amp;",
      "<": "&lt;",
      ">": "&gt;",
      '"': "&quot;",
      "'": "&#039;",
    };
    return map[char];
  });
}

function buildQuestion() {
  const text = questionInput.value.trim();
  return {
    raw: text,
    safe: escapeHtml(text),
    full: `${types[activeType].prefix}${text}${types[activeType].suffix}`,
  };
}

function renderWhy(question) {
  analysisBack.innerHTML = `
    <div class="analysis-title">
      <div>
        <p class="eyebrow">Cause Thread</p>
        <h2>${escapeHtml(question.full)}</h2>
      </div>
      <span class="pill">原因线程</span>
    </div>
    <div class="cause-map">
      <section class="cause-node main">
        <span class="node-label">表层现象</span>
        <strong>${question.safe}</strong>
        <p>先把问题当成系统结果，而不是个人缺陷。一个结果通常来自动机、环境、反馈和成本之间的共同作用。</p>
      </section>
      <section class="cause-node">
        <span class="node-label">原因 01</span>
        <strong>即时奖励不足</strong>
        <p>大脑更容易响应立刻可见的收益。目标越抽象，启动阻力越高。</p>
      </section>
      <section class="cause-node">
        <span class="node-label">原因 02</span>
        <strong>路径没有被切小</strong>
        <p>任务边界模糊时，风险感会放大，行动会被推迟到压力足够强。</p>
      </section>
      <section class="cause-node">
        <span class="node-label">验证方法</span>
        <strong>改变一个变量</strong>
        <p>把下一步缩到 10 分钟，观察启动率是否提高。</p>
      </section>
      <section class="cause-node">
        <span class="node-label">结论</span>
        <strong>优先修系统</strong>
        <p>减少选择、降低启动成本、让反馈更近，比单纯要求自律更有效。</p>
      </section>
    </div>
  `;
}

function renderWhatIf(question) {
  analysisBack.innerHTML = `
    <div class="analysis-title">
      <div>
        <p class="eyebrow">Scenario Compare</p>
        <h2>${escapeHtml(question.full)}</h2>
      </div>
      <span class="pill">左右对比</span>
    </div>
    <div class="compare-grid">
      <section class="compare-card">
        <p class="eyebrow">A 方案</p>
        <strong>如果继续保持现状</strong>
        <textarea aria-label="编辑 A 方案">短期最省力，但信息不会增加。风险会在截止时间附近集中爆发，选择余地变小。</textarea>
      </section>
      <section class="compare-card">
        <p class="eyebrow">B 方案</p>
        <strong>如果${question.safe}</strong>
        <textarea aria-label="编辑 B 方案">先得到真实反馈，再决定是否扩大投入。成本更早暴露，心理压力被拆成可处理的小块。</textarea>
      </section>
    </div>
  `;
}

function renderHow(question) {
  analysisBack.innerHTML = `
    <div class="analysis-title">
      <div>
        <p class="eyebrow">Action Anatomy</p>
        <h2>${escapeHtml(question.full)}</h2>
      </div>
      <span class="pill">关键要素</span>
    </div>
    <div class="factor-list">
      <section class="factor-card">
        <span class="factor-index">1</span>
        <strong>定义完成标准</strong>
        <p>把“做好”改写成可判断的交付物：谁看、看什么、怎样算通过。</p>
      </section>
      <section class="factor-card">
        <span class="factor-index">2</span>
        <strong>找最小闭环</strong>
        <p>选择一天内能完成的版本，让问题尽快从想象进入现实。</p>
      </section>
      <section class="factor-card">
        <span class="factor-index">3</span>
        <strong>安排反馈点</strong>
        <p>在执行前决定检查时间，避免只凭感觉判断进展。</p>
      </section>
    </div>
  `;
}

function runAnalysis() {
  const question = buildQuestion();
  if (!question.raw) {
    questionInput.focus();
    return;
  }
  questionCard.classList.remove("is-flipped");

  window.setTimeout(() => {
    if (activeType === "why") renderWhy(question);
    if (activeType === "whatif") renderWhatIf(question);
    if (activeType === "how") renderHow(question);
    questionCard.classList.add("is-flipped");
  }, 180);
}

function setNav(view) {
  navItems.forEach((item) => item.classList.toggle("is-active", item.dataset.view === view));

  Object.entries(panels).forEach(([name, panel]) => {
    panel.classList.toggle("is-focused", name === view);
  });

  if (view === "home") {
    Object.values(panels).forEach((panel) => panel.classList.remove("is-focused"));
  }
}

typeButtons.forEach((button) => {
  button.addEventListener("click", () => setType(button.dataset.type));
});

confirmButton.addEventListener("click", runAnalysis);
questionInput.addEventListener("keydown", (event) => {
  if (event.key === "Enter") runAnalysis();
});

navItems.forEach((item) => {
  item.addEventListener("click", () => setNav(item.dataset.view));
});

setType("why");
