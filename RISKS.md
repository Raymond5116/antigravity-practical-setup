# Risks / 風險說明

English first, 繁體中文 below.

## English

**1. Terms of Service.** Antigravity's terms prohibit modifying or bypassing its runtime. Agy Powertools shows its interface by injecting scripts into Antigravity's renderer over a local debugging port. Its maintainer states publicly that it cannot promise this is free of Terms of Service risk. Some users report account suspensions after installing it; the cause has not been confirmed by Google or by the maintainer. Treat this as a real risk to your Google account.

**2. A local debugging port.** The installer adds `--remote-debugging-port=0` to your Antigravity shortcut. The port listens on `127.0.0.1` by default, but other programs running as the same Windows user can read the port file and connect to Antigravity's interface (the debugging protocol has no login). Do not run untrusted programs while it is open.

**3. Shortcut changes and antivirus.** The installer edits the Antigravity `.lnk` files (Desktop, Start menu, pinned taskbar). Some antivirus products warn about this. Uninstalling restores them.

**4. What is added to the model's context.** agy-fast adds about 6.5 KB of rules and five always-loaded tools to every session. Powertools adds one skill and a hook. Other plugins you already have also add their own skills; many skills make the system prompt longer.

**5. Features that stay off.** In Powertools: multi-account switching, auto-switch, auto-allow of permission prompts, stage updates, efficient-IO request rewriting, a context limit override, and the experimental AI features (translation, prediction, external sub-agents). They are off by default and this preset does not turn them on. Auto-allow and request-changing options carry extra risk. Leave them off.

**6. Network access.** Powertools checks GitHub for updates, fetches exchange rates only if you choose a non-USD currency, and contacts translation or AI services only if you enable those features. agy-fast checks GitHub for updates (notify mode). Neither is meant to send your conversation anywhere by default, but this was established by reading code at the versions listed in `versions.json`, not by monitoring traffic.

**7. Audit limits.** The checks in `versions.json` are keyword scans and partial reading, not a full audit, and they apply only to those exact commits. Newer versions can behave differently.

**8. Not affiliated.** This repository is not affiliated with, endorsed by or supported by Google or by the plugin authors. Bugs in the plugins belong in the authors' repositories.

## 繁體中文

**1. 服務條款。** Antigravity 條款禁止修改或繞過其運行環境。Agy Powertools 透過本機調試埠，將腳本注入 Antigravity 渲染層。作者公開表示，冇辦法保證冇條款風險。有用戶回報安裝後帳號被停用，原因未經 Google 或作者證實。請當成對你 Google 帳號嘅真實風險。

**2. 本機調試埠。** 安裝器會喺你嘅 Antigravity 捷徑加上 `--remote-debugging-port=0`。呢個埠預設只監聽 `127.0.0.1`，但同一個 Windows 使用者下運行嘅其他程式，可以讀取埠檔案並連入 Antigravity 介面（調試協議冇登入驗證）。開住期間請唔好行不明來歷嘅程式。

**3. 捷徑改動同防毒。** 安裝器會修改 Antigravity 嘅 `.lnk` 捷徑（桌面、開始選單、工作列釘選）。部分防毒軟體會警告。解除安裝會還原。

**4. 加入模型上下文嘅內容。** agy-fast 每個對話會加入約 6.5 KB 規則同五個常駐工具。Powertools 加一個 skill 同一個 hook。你已經有嘅其他插件亦會加自己嘅 skill，skill 愈多系統提示愈長。

**5. 保持關閉嘅功能。** Powertools 入面：多帳號切換、自動切號、自動允許權限提示、階段匯報、效率 IO 請求改寫、上下文上限覆寫，以及實驗性 AI 功能（翻譯、預測、外部子智能體）。佢哋預設關閉，預設設定亦唔會開啟。自動允許同會改請求嘅選項風險較高，請保持關閉。

**6. 網絡存取。** Powertools 會連 GitHub 檢查更新；只有你揀非美元貨幣先會取匯率；只有你開啟翻譯或 AI 功能先會連相關服務。agy-fast 會連 GitHub 檢查更新（通知模式）。兩者預設都唔會將你嘅對話傳去任何地方，但呢個結論係讀 `versions.json` 列出版本嘅程式碼得出，並非監察網絡流量。

**7. 查核限制。** `versions.json` 嘅查核只係關鍵字掃描同部分閱讀，唔係完整審計，亦只適用於嗰幾個提交碼。新版本可能行為唔同。

**8. 無關聯。** 本倉庫同 Google 或各插件作者冇關聯，亦未獲佢哋認可或支援。插件本身嘅問題請向作者倉庫反映。
