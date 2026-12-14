-- 메인 화면 "상단 고정"과 "순서 변경"용 컬럼 추가 (Supabase SQL Editor에서 한 번만 실행)
-- 기존 데이터와 기존 코드에 영향 없음(컬럼만 추가).

ALTER TABLE books ADD COLUMN IF NOT EXISTS pinned BOOLEAN NOT NULL DEFAULT FALSE;
ALTER TABLE books ADD COLUMN IF NOT EXISTS sort_order INTEGER NOT NULL DEFAULT 0;

-- 지금 보이는 순서(최근 추가한 책이 위)를 그대로 sort_order에 기록
UPDATE books
SET sort_order = sub.rn
FROM (
  SELECT id, ROW_NUMBER() OVER (ORDER BY created_at DESC) AS rn
  FROM books
) AS sub
WHERE books.id = sub.id;
