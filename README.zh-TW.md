# Antigravity Practical Setup（實用設定包）

[English](README.md) | 繁體中文

一個為 Windows 上 Google Antigravity 準備嘅**鎖定版本**設定包：兩個社群插件加一份設定預設。

本倉庫**冇包含任何插件程式碼**。安裝腳本會由各插件作者自己嘅倉庫，按指定提交碼下載，提交碼唔一致就會停止。

> **安裝前請先睇 [RISKS.md](RISKS.md)。**
> Agy Powertools 係透過本機調試埠，將腳本注入 Antigravity 介面。作者公開表示，條款風險冇辦法排除，亦有用戶回報帳號被停用（原因未證實）。請唔好用喺一個你輸唔起嘅帳號上。

## 包含咩

| 插件 | 作者 | 鎖定版本 | 功能 |
| :--- | :--- | :--- | :--- |
| [Agy Powertools](https://github.com/WhiteBr1ck/agy-powertools) | WhiteBr1ck | v2.19.20 | 介面增強：輸入框旁額度雙環、上下文同速度、用量概覽、緊湊排版 |
| [agy-fast](https://github.com/INK-Q/agy-fast) | INK-Q | v0.3.4 | 批次搜尋、多檔修改、並行檢查，加上減少模型回合嘅規則 |

兩個都係 MIT 授權。準確提交碼見 [versions.json](versions.json)。

佢哋會加入模型上下文嘅內容：agy-fast 約 6.5 KB 規則加五個常駐工具；Powertools 加一個 skill 同一個 hook（遙測 hook 預設關閉）。

**不包含**、預設亦**唔會開啟**：Powertools 嘅多帳號切換、自動允許權限、請求改寫同實驗性 AI 功能。佢哋預設關閉，請保持關閉。

## 設定預設

只會喺你加 `-ApplyPreset` 時套用，套用前會先備份你現有嘅 Powertools 設定。佢只改 7 項，其他不變：

| 設定 | 值 | 效果 |
| :--- | :--- | :--- |
| `composerQuota` | 開 | 輸入框旁顯示額度環 |
| `composerQuotaWindow` | `both` | 同時顯示 5 小時同每週兩個環 |
| `overviewQuota` | 開 | 右側概覽顯示目前額度 |
| `turnMeta` | 開 | 每則回覆下面顯示用時同 Token |
| `titlebarQuickPanel` | 開 | 標題列快捷面板按鈕 |
| `progressOrb` | 關 | 關閉任務進度入面嘅 3D 粒子球 |
| `overviewRange` | `week` | 用量概覽用 `week` 範圍，而唔係預設嘅額度週期 |

語言同貨幣刻意冇放入預設。

## 安裝（Windows、PowerShell）

需要：Antigravity（至少開過一次）、`git`、Node.js 22.13 或以上。

```powershell
git clone https://github.com/Raymond5116/antigravity-practical-setup.git
cd antigravity-practical-setup

# 1. 只核對鎖定嘅提交碼，唔安裝
powershell -NoProfile -ExecutionPolicy Bypass -File .\install.ps1 -VerifyOnly

# 2. 安裝，並套用預設
powershell -NoProfile -ExecutionPolicy Bypass -File .\install.ps1 -ApplyPreset
```

之後請完全關閉 Antigravity，再由「開始」選單捷徑重新開啟。Powertools 安裝器會喺嗰個捷徑加上調試參數。

選項：`-SkipPowertools`、`-SkipFast`。執行前請先睇 `install.ps1`，佢好短。

呢個安裝腳本唔支援 macOS 同 Linux，亦未測試過。

## 解除安裝

- Agy Powertools：用 PowerShell 執行 `%USERPROFILE%\.gemini\config\plugins\agy-powertools\uninstall.ps1`，佢會還原佢改過嘅捷徑。
- agy-fast：`agy plugin uninstall agy-fast`。如果提示插件使用中，請關閉 Antigravity 再試。

## 查核範圍

每個組件嘅範圍見 [versions.json](versions.json)。簡單講：Powertools v2.19.19 逐檔審閱過，v2.19.19 至 v2.19.20 嘅改動用關鍵字掃描；agy-fast 嘅安裝器、hooks、MCP 設定、規則同打包檔用關鍵字掃描。呢啲唔係安全保證。想更新鎖定版本之前，請自己睇作者嘅改動。

## 授權

MIT，見 [LICENSE](LICENSE)。鳴謝見 [NOTICE.md](NOTICE.md)。本專案同 Google 冇關係。
