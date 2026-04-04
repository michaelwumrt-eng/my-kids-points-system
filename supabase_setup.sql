-- 家庭帳號表（含小孩顏色欄位）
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
create policy "allow all records"  on records  for all using (true) with check (true);


-- 如果你曾用舊版 README 建過 families，補上顏色欄位
alter table families add column if not exists gender_k1 text default 'boy';
alter table families add column if not exists gender_k2 text default 'girl';
alter table families add column if not exists color_k1 text default 'rose';
alter table families add column if not exists color_k2 text default 'purple';
