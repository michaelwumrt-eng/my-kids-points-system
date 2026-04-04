# ⭐ 寶貝集點系統 — 部署說明

> 完成後你會有一個免費的網址，任何裝置打開都能用，資料雲端同步。
> 朋友用同一個網址，自己建立帳號，資料完全獨立。

---

## 步驟一：建立 Supabase 資料庫（免費，約 5 分鐘）

### 1-1 建立帳號與專案
1. 前往 [supabase.com](https://supabase.com)，用 Google 或 GitHub 登入
2. 點「New Project」
3. 填入專案名稱（例如 `kids-points`），設定資料庫密碼，選擇區域（建議選 **Southeast Asia - Singapore**）
4. 等待約 1 分鐘建立完成

### 1-2 建立資料表
進入你的專案後，點左側 **SQL Editor**，貼上以下 SQL 並按「Run」：

```sql
-- 家庭帳號表
create table families (
  id text primary key,
  name text not null,
  kid1 text not null,
  kid2 text not null,
  pwd_dad text not null,
  pwd_mom text not null,
  gender_k1 text default 'boy',
  gender_k2 text default 'girl',
  color_k1 text default 'rose',
  color_k2 text default 'purple',
  score_k1 integer default 0,
  score_k2 integer default 0,
  created_at timestamptz default now()
);

-- 紀錄表
create table records (
  id bigserial primary key,
  family_id text references families(id) on delete cascade,
  kid text,
  type text,
  pts integer,
  delta integer,
  note text,
  time text,
  operator text,
  ts bigint,
  created_at timestamptz default now()
);

-- 讓前端可以讀寫（anon key 存取）
alter table families enable row level security;
alter table records enable row level security;

create policy "allow all families" on families for all using (true) with check (true);
create policy "allow all records" on records for all using (true) with check (true);
```

如果你前面已經照舊版說明建立過資料表，請再到 **SQL Editor** 執行這段補救 SQL：

```sql
alter table families add column if not exists gender_k1 text default 'boy';
alter table families add column if not exists gender_k2 text default 'girl';
alter table families add column if not exists color_k1 text default 'rose';
alter table families add column if not exists color_k2 text default 'purple';
```

### 1-3 取得 API 資訊
1. 點左側 **Project Settings → API**
2. 複製以下兩個值：
   - **Project URL**（例如 `https://abcdefgh.supabase.co`）
   - **anon public key**（以 `eyJ` 開頭的長字串）

---

## 步驟二：修改 index.html

用任何文字編輯器打開 `index.html`，找到開頭的這兩行：

```javascript
const SUPABASE_URL = 'YOUR_SUPABASE_URL';
const SUPABASE_ANON_KEY = 'YOUR_SUPABASE_ANON_KEY';
```

換成你剛複製的值：

```javascript
const SUPABASE_URL = 'https://你的專案.supabase.co';
const SUPABASE_ANON_KEY = 'eyJ開頭的那一串長字串';
```

儲存檔案。

---

## 步驟三：發布到 GitHub Pages（免費，約 3 分鐘）

### 3-1 建立 GitHub 帳號與 Repository
1. 前往 [github.com](https://github.com)，登入（沒有帳號就免費註冊）
2. 點右上角「+」→「New repository」
3. Repository name 填 `kids-points`（或任何名字）
4. 選 **Public**（才能免費開 Pages）
5. 點「Create repository」

### 3-2 上傳檔案
在新建立的 repo 頁面：
1. 點「uploading an existing file」
2. 至少把修改好的 `index.html` 拖進去
3. 如果你也有一起調整說明或 SQL，建議把 `README.md` 和 `supabase_setup.sql` 一起上傳
4. 點「Commit changes」

### 3-3 開啟 GitHub Pages
1. 點上方的 **Settings** 分頁
2. 左側選「Pages」
3. Source 選 **Deploy from a branch**
4. Branch 選 **main**，資料夾選 **/ (root)**
5. 點「Save」

等待約 1 分鐘後，頁面上會出現你的網址：
```
https://你的帳號.github.io/kids-points/
```

---

## 完成！

- 把網址傳給太太，她可以直接登入
- 把網址分享給朋友，他們第一次打開會進入「建立帳號」畫面，設定自己的家庭、小孩名字、密碼，資料完全獨立
- 所有裝置（手機、平板、電腦）打開同一個網址都能同步

### 目前版本支援的功能

- 建立家庭時可以設定家庭名稱、兩個孩子名字、孩子圖示、孩子顏色、爸爸密碼、媽媽密碼
- 第一次打開網址時，如果已經有家庭代碼，可以直接在首頁下方輸入家庭代碼加入，不用重新建立家庭
- 登入後主頁會顯示家庭代碼，可複製給另一位家長
- 登入後的「家庭設定」預設收起來，按下按鈕才會展開
- 在網站內可以直接修改家庭名稱、小孩名字、孩子圖示、孩子顏色、爸爸密碼、媽媽密碼

### 和家人一起使用

1. 其中一位家長先建立家庭帳號
2. 進入主頁後，複製畫面上的「家庭代碼」
3. 把家庭代碼傳給另一位家長
4. 另一位家長打開同一個 GitHub Pages 網址
5. 如果是第一次打開，直接在首頁下方的「加入已建立的家庭」輸入家庭代碼
6. 載入家庭後，選擇爸爸或媽媽，再輸入自己的密碼登入

### 孩子圖示規則

- 第一個孩子男孩：`👦🏻`
- 第一個孩子女孩：`🧒🏻`
- 第二個孩子男孩：`👶🏻`
- 第二個孩子女孩：`👧🏻`

---

## 常見問題

**Q：密碼忘記了怎麼辦？**  
可以有兩種方式：
1. 登入後打開主頁的「家庭設定」直接修改
2. 或進入 Supabase → Table Editor → families，直接修改 `pwd_dad` / `pwd_mom`

**Q：家庭名稱、小孩名字、顏色或圖示之後可以改嗎？**  
可以。登入後打開主頁的「家庭設定」就能直接更新。

**Q：第一次開啟網址，為什麼還是看到建立家庭頁？**  
這是正常的。現在首頁下方已經有「加入已建立的家庭」區塊，如果你是加入既有家庭，不需要重新建立，直接輸入家庭代碼即可。

**Q：可以支援 3 個小孩嗎？**  
目前版本固定兩個小孩。需要改的話可以修改 HTML 的欄位與資料表。

**Q：朋友的資料和我的資料會混在一起嗎？**  
不會。每個家庭有獨立的 `id`，資料完全隔開。

**Q：Supabase 免費版有限制嗎？**  
免費版每個月有 50,000 行讀取次數，對家庭使用完全夠用。超過才需要付費。
