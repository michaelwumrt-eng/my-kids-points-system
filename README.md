# ⭐ 寶貝集點系統

一個專為家長設計的小孩集點管理工具，支援雙親登入、即時雲端同步、Face ID 快速登入。

> 由 [巴哥來了](https://hcbtw.com) 開源分享 ❤️

---

## ✨ 功能特色

- 👨👩 爸爸/媽媽各自密碼登入
- 📱 支援 iPhone Face ID / Android 指紋快速登入
- ☁️ Firebase 雲端即時同步，兩支手機同步點數
- 📋 加減點紀錄，附備注與操作者（爸爸/媽媽）
- 🔍 依孩子、加點/扣點篩選紀錄
- ⭐ 每 10 點自動累積星星
- 🆓 完全免費，純前端單一 HTML 檔案

---

## 🚀 快速開始

### 第一步：建立 Firebase 專案

1. 前往 [Firebase Console](https://console.firebase.google.com)，用 Google 帳號登入
2. 點「**新增專案**」→ 取名（例如 `kids-points`）→ 建立
3. 左側選單點「**Realtime Database**」→「建立資料庫」
4. 地區選 **asia-southeast1（Singapore）** → 選「**以測試模式啟動**」→ 啟用
5. 左側點「**專案設定**（齒輪圖示）」→ 往下找「您的應用程式」→ 點「**</>**」
6. 取名後點「**註冊應用程式**」→ 切換到「**CDN**」模式
7. 複製 `firebaseConfig` 裡的以下資訊備用：
   - `apiKey`
   - `databaseURL`
   - `projectId`
   - `appId`

### 第二步：設定資料庫規則

在 Firebase Console → Realtime Database → **規則** 分頁，貼上：

```json
{
  "rules": {
    ".read": true,
    ".write": true
  }
}
```

點「發布」。

### 第三步：部署網站

**方法一：Netlify（最快，免費）**

1. 下載本 repo 的 `index.html`
2. 前往 [app.netlify.com/drop](https://app.netlify.com/drop)
3. 把 `index.html` 拖進去
4. 得到網址，例如 `https://xxx.netlify.app`

**方法二：Zeabur**

1. 前往 [zeabur.com](https://zeabur.com)
2. 新增專案 → 新增服務 → Static Site
3. 上傳 `index.html`

**方法三：自己的主機**

直接把 `index.html` 丟到任何靜態空間即可。

### 第四步：首次設定

第一次開啟網址，會看到「**首次設定**」畫面：

1. 填入 Firebase 的 `Database URL`、`API Key`、`Project ID`、`App ID`
2. 填入兩個小孩的名字
3. 設定爸爸和媽媽各自的密碼
4. 點「**開始使用**」

設定完成後，下次開啟會直接到登入頁面。

---

## 📱 加入手機桌面（像 App 一樣使用）

**iPhone：**
Safari 開啟網址 → 下方分享按鈕 → 「**加入主畫面**」

**Android：**
Chrome 開啟網址 → 右上角三點 → 「**新增至主畫面**」

---

## 👁 啟用 Face ID / 指紋登入

1. 第一次用密碼登入後，系統會詢問是否啟用 Face ID
2. 點確定，通過 Face ID 驗證
3. 之後登入頁面會出現「使用 Face ID 登入」按鈕
4. 爸爸媽媽各自在自己的手機設定，互不影響

> 注意：Face ID 資訊僅存在你的裝置上，不會上傳任何地方

---

## 🔧 常見問題

**Q：兩支手機的點數不同步？**
請確認 Firebase Realtime Database 的規則已設定為公開讀寫，且兩支手機開啟的是同一個網址。

**Q：想改密碼怎麼辦？**
登入後找到頁面底部「重新設定系統」，重新填入設定即可。

**Q：Firebase 免費嗎？**
是，Firebase Spark 方案（免費）對家用集點系統完全夠用，不會超過用量限制。

**Q：資料安全嗎？**
點數資料存在你自己的 Firebase 資料庫，只有知道你網址的人才能存取。密碼只存在裝置本機，不會上傳。

---

## 📄 授權

MIT License — 自由使用、修改、分享，保留出處即可。

---

## 🙏 致謝

由 [巴哥來了](https://hcbtw.com) (@hcbtw) 製作並開源  
如果對你有幫助，歡迎幫忙點個 ⭐ Star！
