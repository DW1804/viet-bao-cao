-- =====================================================================
-- verify_final.sql — v7 (Phase 4)
--
--   Chay:
--     docker exec -i odoo18-db psql -U odoo -d SupplyForceAI < verify_final.sql
--     docker exec -i odoo18-db psql -U odoo -d sf_test       < verify_final.sql
--
--   CHANGELOG v6 -> v7 (2026-12-14, Phase 4)
--     1. C7/C8/C9 nang tu 5 len 6 (them mau thu ERP-YC-06) — dung quyet dinh #3.
--        Bat bien giu nguyen: MOI mau thu crm.lead deu co subject VI va body > 400.
--     2. Them 6 phep kiem moi (50..55): dinh muc + webhook outbound
--          50 Q1 [tang A] du 4 goi dinh muc 40/200/1500/100
--          51 Q2 [tang A] ERP-YC-06 hop le (subject + body > 400)
--          52 Q3 [tang A] khong co dong log outbound nao sai dinh dang
--          53 Q4 [tang A] endpoint outbound chi thuoc 2 API da dinh nghia
--          54 Q5 [tang B] ca 2 endpoint outbound deu co log that
--          55 Q6 [tang B] co it nhat 1 lan retry (attempt_no >= 2)
--     3. Nguong chan bao DAT gia: 49 -> 55 phep kiem
--
--   CHANGELOG v5 -> v6 (2026-12-14, Phase 3): T1-T7 (nhat ky giao dich)
--   CHANGELOG v4 -> v5 (2026-12-14, Phase 2): A0-A6 (tac vu don kho)
--   CHANGELOG v3 -> v4 (2026-12-14, Phase 1): phan tang A/B/F + D12-D14
--
--   NGUYEN TAC:
--     1. ON_ERROR_STOP on  -> loi SQL la DUNG NGAY, khong chay tiep
--     2. Ket luan chi la DAT khi: so_fail = 0, khong phep kiem nao thieu phan tang,
--        VA du 55 phep kiem
--     3. Chi doc, khong sua du lieu
-- =====================================================================

\set ON_ERROR_STOP on
\pset pager off
\pset border 2
SET client_encoding TO 'UTF8';

\echo ''
\echo '=============================================================='
\echo 'VERIFY FINAL v3 — SupplyForceAI'
\echo '=============================================================='
\echo 'Neu script dung giua chung: do la LOI SQL, KHONG phai DAT.'
\echo ''

SELECT now() AS thoi_diem_kiem, current_database() AS db;

-- =====================================================================
\echo ''
\echo '--- 0. KIEM SCHEMA (cot nao thuc su ton tai) ---'
\echo 'In ra de doi chieu: neu ten cot khac, sua 1 dong trong muc 2.'
SELECT c.relname AS bang, a.attname AS cot
FROM pg_attribute a
JOIN pg_class c ON c.oid = a.attrelid
JOIN pg_namespace n ON n.oid = c.relnamespace AND n.nspname = 'public'
WHERE c.relname IN ('crm_stage', 'uom_uom', 'mail_template',
                    'contract_template', 'contract_template_line',
                    'product_pricelist_item', 'crm_lead')
  AND a.attnum > 0 AND NOT a.attisdropped
  AND a.attname ~ 'active|factor|uom_type|recurring|automatic_price|percent_price|subject|body_html|team_id|is_won|fold|journal|interval'
ORDER BY 1, 2;

-- =====================================================================
\echo ''
\echo '--- 1. DAU VAN TAY ---'
SELECT (SELECT count(*) FROM sf_risk_snapshot)                        AS snapshot_tong,
       (SELECT COALESCE(max(id),0) FROM sf_risk_snapshot)             AS snapshot_max_id,
       (SELECT count(*) FROM sf_risk_snapshot
         WHERE event_id LIKE 'demo-%')                                AS snapshot_demo,
       (SELECT count(*) FROM sf_risk_snapshot
         WHERE event_id LIKE 'legacy-%')                              AS snapshot_legacy,
       (SELECT count(*) FROM base_automation)                         AS automation,
       (SELECT count(*) FROM mail_template
         WHERE model_id = (SELECT id FROM ir_model WHERE model='crm.lead')) AS mau_thu,
       (SELECT count(*) FROM product_template
         WHERE default_code LIKE 'SF-%')                              AS san_pham;

-- =====================================================================
\echo ''
\echo '--- 2. 55 PHEP KIEM (tang A / B / F) ---'

CREATE TEMP TABLE vf_results (kiem text, ket_qua text, thu_tu int);
TRUNCATE vf_results;

-- Phan tang phep kiem. Moi thu_tu trong khoi duoi day BAT BUOC co 1 dong o day;
-- thieu dong nao thi tong ket bao LOI CAU HINH, khong duoc phep ket luan DAT.
CREATE TEMP TABLE vf_tang (thu_tu int PRIMARY KEY, tang text, ghi_chu text);
TRUNCATE vf_tang;
INSERT INTO vf_tang VALUES
  (1,'A','D1  bat bien du lieu'),
  (2,'A','D2  bat bien du lieu'),
  (3,'F','D3  dau van tay ban nop 40 snapshot'),
  (4,'F','D4  dau van tay ban nop max_id 120'),
  (5,'F','D5  dau van tay 3 snapshot demo'),
  (6,'F','D6  dau van tay 8 snapshot legacy'),
  (7,'A','D7  lead demo khop snapshot'),
  (8,'A','D8  moc thoi gian tren lead demo'),
  (9,'A','D9  lead 11 o Kiem tra'),
  (10,'A','D10 lead 13 o Cho duyet'),
  (11,'A','D11 lead 12 da luu tru'),
  (12,'A','C1  pipeline 5 giai doan'),
  (13,'A','C2  chi Live co is_won'),
  (14,'A','C3  is_won/fold khong NULL'),
  (15,'A','C4  9 automation active'),
  (16,'A','C5  4 quy tac on_stage_set'),
  (17,'A','C6  khong domain stage_id so'),
  (18,'A','C7  5 mau thu crm.lead'),
  (19,'A','C8  mau thu co subject'),
  (20,'A','C9  mau thu co body > 400'),
  (21,'A','C10 4 san pham SF'),
  (22,'A','C11 UoM quy doi 30 ngay'),
  (23,'A','C11b UoM type bigger'),
  (24,'A','C12 bang gia ADV -10%'),
  (25,'A','C13 3 mau hop dong'),
  (26,'A','C14 Enterprise auto-price false'),
  (27,'A','C15 8 ly do that bai'),
  (28,'A','S1  dev_bypass_signature false'),
  (29,'A','S2  hmac_secret da cau hinh'),
  (30,'A','S3  quyen snapshot khong cho xoa'),
  (31,'A','S4  15 truong x_ tren crm.lead'),
  (32,'A','S5  khong x_ readonly o tang model'),
  (33,'A','D12 lead demo khop DU 5 truong (Phase 1)'),
  (34,'A','D13 khong lead nao thieu critical_sku_count (Phase 1)'),
  (35,'A','D14 critical_count = 0 thi critical_pct = 0, khong NULL (Phase 1)'),
  (36,'A','A1  khong co activity canh bao trung (Phase 2)'),
  (37,'A','A2  activity canh bao dung han 3 hoac 7 ngay (Phase 2)'),
  (38,'A','A3  moi lead toi da 1 canh bao trong 7 ngay (Phase 2)'),
  (39,'A','A4  activity canh bao khong co user_id rong (Phase 2)'),
  (40,'A','A0  mail.activity.type SupplyForge ton tai (Phase 2)'),
  (41,'B','A5  co it nhat 1 canh bao duoc sinh ra (Phase 2)'),
  (42,'A','A6  note muc high co du 2 nhanh hanh dong (Phase 2)'),
  (43,'A','T1  bang sf.transaction.log ton tai, du cot (Phase 3)'),
  (44,'A','T2  ACL nhat ky: doc+tao, khong sua, khong xoa (Phase 3)'),
  (45,'A','T3  moi dong log dung dinh dang (Phase 3)'),
  (46,'A','T4  dong log cua ca loi van co hash va error_code (Phase 3)'),
  (47,'A','T5  partial unique index tren sf_tenant_ref (Phase 3)'),
  (48,'B','T6  ca 2 endpoint deu co log (Phase 3)'),
  (49,'B','T7  co it nhat 1 dong log status >= 400 (Phase 3)'),
  (50,'A','Q1  du 4 goi dinh muc 40/200/1500/100 (Phase 4)'),
  (51,'A','Q2  ERP-YC-06 hop le (Phase 4)'),
  (52,'A','Q3  khong dong log outbound nao sai dinh dang (Phase 4)'),
  (53,'A','Q4  endpoint outbound chi thuoc 2 API (Phase 4)'),
  (54,'B','Q5  ca 2 endpoint outbound deu co log that (Phase 4)'),
  (55,'B','Q6  co it nhat 1 lan retry outbound (Phase 4)');

INSERT INTO vf_results
SELECT * FROM (
WITH results AS (

-- ---------------------------------------------------------------- du lieu
  SELECT 'D1  Khong co event_id rong' AS kiem,
         CASE WHEN count(*) = 0 THEN 'PASS'
              ELSE 'FAIL (' || count(*) || ' ban ghi)' END AS ket_qua,
         1 AS thu_tu
  FROM sf_risk_snapshot
  WHERE event_id IS NULL OR btrim(event_id) = ''

  UNION ALL
  SELECT 'D2  Khong co event_id trung',
         CASE WHEN count(*) = 0 THEN 'PASS'
              ELSE 'FAIL (' || count(*) || ' nhom)' END,
         2
  FROM (SELECT event_id FROM sf_risk_snapshot
        GROUP BY event_id HAVING count(*) > 1) d

  UNION ALL
  SELECT 'D3  snapshot_tong = 40',
         CASE WHEN count(*) = 40 THEN 'PASS' ELSE 'FAIL (' || count(*) || ')' END,
         3
  FROM sf_risk_snapshot

  UNION ALL
  SELECT 'D4  snapshot_max_id = 120',
         CASE WHEN COALESCE(max(id),0) = 120 THEN 'PASS'
              ELSE 'FAIL (' || COALESCE(max(id),0) || ')' END,
         4
  FROM sf_risk_snapshot

  UNION ALL
  SELECT 'D5  Co dung 3 snapshot demo',
         CASE WHEN count(*) = 3 THEN 'PASS' ELSE 'FAIL (' || count(*) || ')' END,
         5
  FROM sf_risk_snapshot WHERE event_id LIKE 'demo-%'

  UNION ALL
  SELECT 'D6  Co dung 8 snapshot legacy',
         CASE WHEN count(*) = 8 THEN 'PASS' ELSE 'FAIL (' || count(*) || ')' END,
         6
  FROM sf_risk_snapshot WHERE event_id LIKE 'legacy-%'

-- ------------------------------------------- NHAT QUAN LEAD <-> SNAPSHOT
-- D7 la phep kiem bat loi "ghi mot phan" (x_critical_sku_count bi bo sot)
  UNION ALL
  SELECT 'D7  Lead demo khop snapshot moi nhat (pct/sku/churn)',
         CASE WHEN count(*) = 0 THEN 'PASS'
              ELSE 'FAIL (lead ' || string_agg(l.id::text, ',') || ')' END,
         7
  FROM crm_lead l
  JOIN (SELECT DISTINCT ON (partner_id) partner_id, critical_pct,
               critical_count, churn_risk
        FROM sf_risk_snapshot ORDER BY partner_id, id DESC) s
    ON s.partner_id = l.partner_id
  WHERE l.id IN (11,12,13)
    AND (l.x_critical_pct       IS DISTINCT FROM s.critical_pct
      OR l.x_critical_sku_count IS DISTINCT FROM s.critical_count
      OR l.x_churn_risk         IS DISTINCT FROM s.churn_risk)

  UNION ALL
  -- SUA v2: loc 2 lead nhung doi count = 3 -> doi thanh 2
  SELECT 'D8  2 lead demo co du 2 moc thoi gian',
         CASE WHEN count(*) = 2 THEN 'PASS'
              ELSE 'FAIL (' || count(*) || '/2)' END,
         8
  FROM crm_lead
  WHERE id IN (11,13)
    AND x_last_snapshot IS NOT NULL
    AND x_last_interaction_date IS NOT NULL

  UNION ALL
  SELECT 'D9  Lead 11 o Kiem tra, co nguoi kiem tra',
         CASE WHEN count(*) = 1 THEN 'PASS'
              ELSE 'FAIL (' || count(*) || ')' END,
         9
  FROM crm_lead WHERE id = 11 AND stage_id = 1 AND x_audit_by IS NOT NULL

  UNION ALL
  SELECT 'D10 Lead 13 o Cho duyet',
         CASE WHEN count(*) = 1 THEN 'PASS' ELSE 'FAIL (' || count(*) || ')' END,
         10
  FROM crm_lead WHERE id = 13 AND stage_id = 4

  UNION ALL
  SELECT 'D11 Lead 12 da luu tru (active = false)',
         CASE WHEN count(*) = 1 THEN 'PASS' ELSE 'FAIL (' || count(*) || ')' END,
         11
  FROM crm_lead WHERE id = 12 AND active = false

-- ---------------------------------------------------------------- cau hinh
  UNION ALL
  -- SUA v2: crm_stage KHONG co cot active -> bo dieu kien do
  SELECT 'C1  Team 4 co dung 5 giai doan',
         CASE WHEN count(*) = 5 THEN 'PASS' ELSE 'FAIL (' || count(*) || ')' END,
         12
  FROM crm_stage WHERE team_id = 4

  UNION ALL
  SELECT 'C2  Chi giai doan Live co is_won',
         CASE WHEN count(*) = 1 THEN 'PASS' ELSE 'FAIL (' || count(*) || ')' END,
         13
  FROM crm_stage WHERE team_id = 4 AND is_won

  UNION ALL
  SELECT 'C3  Khong giai doan nao co is_won/fold NULL',
         CASE WHEN count(*) = 0 THEN 'PASS' ELSE 'FAIL (' || count(*) || ')' END,
         14
  FROM crm_stage WHERE team_id = 4 AND (is_won IS NULL OR fold IS NULL)

  UNION ALL
  SELECT 'C4  Co 9 automation, ca 9 active',
         CASE WHEN count(*) = 9 AND count(*) FILTER (WHERE active) = 9
              THEN 'PASS' ELSE 'FAIL (' || count(*) || '/' ||
              count(*) FILTER (WHERE active) || ')' END,
         15
  FROM base_automation

  UNION ALL
  SELECT 'C5  4 quy tac kiem soat dung on_stage_set',
         CASE WHEN count(*) = 4 THEN 'PASS' ELSE 'FAIL (' || count(*) || ')' END,
         16
  FROM base_automation WHERE trigger = 'on_stage_set'

  UNION ALL
  SELECT 'C6  Khong filter_domain nao dung stage_id so',
         CASE WHEN count(*) = 0 THEN 'PASS'
              ELSE 'FAIL (' || string_agg(id::text, ',') || ')' END,
         17
  FROM base_automation
  WHERE filter_domain ~ $$['"]stage_id['"],\s*['"]?=+['"]?\s*,?\s*\d+$$

  UNION ALL
  -- v7: nang 5 -> 6 do them ERP-YC-06 (quyet dinh #3). Bat bien khong doi:
  -- dem TOAN BO mau thu cua crm.lead, yeu cau dung 6 (5 cu + ERP-YC-06).
  SELECT 'C7  Co 6 mau thu tren crm.lead',
         CASE WHEN count(*) = 6 THEN 'PASS' ELSE 'FAIL (' || count(*) || ')' END,
         18
  FROM mail_template
  WHERE model_id = (SELECT id FROM ir_model WHERE model = 'crm.lead')

  UNION ALL
  -- Bat bien: MOI mau thu (khong chi 6) deu phai co subject VI khong rong.
  SELECT 'C8  Ca 6 mau thu co subject',
         CASE WHEN count(*) = 6 THEN 'PASS'
              ELSE 'FAIL (' || count(*) || '/6)' END,
         19
  FROM mail_template
  WHERE model_id = (SELECT id FROM ir_model WHERE model = 'crm.lead')
    AND (subject->>'vi_VN') IS NOT NULL
    AND btrim(subject->>'vi_VN') <> ''

  UNION ALL
  SELECT 'C9  Ca 6 mau thu co body > 400 ky tu',
         CASE WHEN count(*) = 6 THEN 'PASS'
              ELSE 'FAIL (' || count(*) || '/6)' END,
         20
  FROM mail_template
  WHERE model_id = (SELECT id FROM ir_model WHERE model = 'crm.lead')
    AND length(COALESCE(body_html->>'vi_VN', '')) > 400

  UNION ALL
  SELECT 'C10 Co 4 san pham SF',
         CASE WHEN count(*) = 4 THEN 'PASS' ELSE 'FAIL (' || count(*) || ')' END,
         21
  FROM product_template WHERE default_code LIKE 'SF-%'

  UNION ALL
  -- SUA v2: Odoo co the luu factor = 30 (bigger) HOAC = 1/30 (0.0333).
  -- Kiem theo TY SO quy doi thuc te, khong theo gia tri tho cua cot factor.
  SELECT 'C11 4 san pham dung UoM quy doi = 30 ngay',
         CASE WHEN count(*) = 4 THEN 'PASS'
              ELSE 'FAIL (' || count(*) || '/4)' END,
         22
  FROM product_template pt
  JOIN uom_uom u ON u.id = pt.uom_id
  WHERE pt.default_code LIKE 'SF-%'
    AND (u.name->>'en_US') ILIKE '%month%'
    AND round( (CASE WHEN u.factor >= 1 THEN u.factor
                     ELSE 1.0 / NULLIF(u.factor, 0) END)::numeric, 2) = 30.00

  UNION ALL
  SELECT 'C11b UoM type = bigger, khong phai reference',
         CASE WHEN count(*) = 0 THEN 'PASS'
              ELSE 'FAIL (' || string_agg(u.name->>'en_US', ',') || ')' END,
         23
  FROM uom_uom u
  WHERE (u.name->>'en_US') ILIKE '%month%' AND u.uom_type = 'reference'

  UNION ALL
  SELECT 'C12 Bang gia 1 chi gan SF-ADV, giam 10%',
         CASE WHEN count(*) = 1 THEN 'PASS' ELSE 'FAIL (' || count(*) || ')' END,
         24
  FROM product_pricelist_item i
  JOIN product_template pt ON pt.id = i.product_tmpl_id
  WHERE i.pricelist_id = 1 AND pt.default_code = 'SF-ADV'
    AND i.percent_price = 10

  UNION ALL
  SELECT 'C13 Co 3 mau hop dong, dung 1 yearly',
         CASE WHEN count(*) = 3
               AND count(*) FILTER (WHERE recurring_rule_type = 'yearly') = 1
              THEN 'PASS' ELSE 'FAIL (' || count(*) || ')' END,
         25
  FROM contract_template

  UNION ALL
  SELECT 'C14 Mau Enterprise auto-price = false',
         CASE WHEN count(*) = 1 THEN 'PASS' ELSE 'FAIL (' || count(*) || ')' END,
         26
  FROM contract_template_line l
  JOIN contract_template t ON t.id = l.contract_id
  WHERE t.recurring_rule_type = 'yearly' AND l.automatic_price = false

  UNION ALL
  SELECT 'C15 Co 8 ly do that bai',
         CASE WHEN count(*) = 8 THEN 'PASS' ELSE 'FAIL (' || count(*) || ')' END,
         27
  FROM crm_lost_reason

-- ---------------------------------------------------------------- bao mat
  UNION ALL
  SELECT 'S1  dev_bypass_signature = false',
         CASE WHEN COALESCE((SELECT value FROM ir_config_parameter
                             WHERE key = 'sf.api.dev_bypass_signature'), '') = 'false'
              THEN 'PASS' ELSE 'FAIL' END,
         28

  UNION ALL
  SELECT 'S2  hmac_secret da cau hinh (khac rong)',
         CASE WHEN COALESCE((SELECT value FROM ir_config_parameter
                             WHERE key = 'sf.api.hmac_secret'), '') <> ''
              THEN 'PASS' ELSE 'FAIL' END,
         29

  UNION ALL
  SELECT 'S3  Quyen sf.risk.snapshot khong cho xoa',
         CASE WHEN count(*) > 0 AND bool_and(NOT perm_unlink)
              THEN 'PASS' ELSE 'FAIL' END,
         30
  FROM ir_model_access a JOIN ir_model m ON m.id = a.model_id
  WHERE m.model = 'sf.risk.snapshot'

  UNION ALL
  SELECT 'S4  15 truong x_ tren crm.lead',
         CASE WHEN count(*) = 15 THEN 'PASS' ELSE 'FAIL (' || count(*) || ')' END,
         31
  FROM ir_model_fields WHERE model = 'crm.lead' AND name ~ '^x_'

  UNION ALL
  SELECT 'S5  Khong truong x_ nao readonly o tang model',
         CASE WHEN count(*) = 0 THEN 'PASS' ELSE 'FAIL (' || count(*) || ')' END,
         32
  FROM ir_model_fields
  WHERE model = 'crm.lead' AND name ~ '^x_' AND readonly

-- --------------------------------------- PHASE 1: dong bo lead <-> snapshot
  UNION ALL
  -- D12: manh hon D7 — doi chieu CA 5 truong, ke ca moc thoi gian va pain point.
  SELECT 'D12 Lead demo khop DU 5 truong (khong chi 3)',
         CASE WHEN count(*) = 0 THEN 'PASS'
              ELSE 'FAIL (lead ' || string_agg(l.id::text, ',') || ')' END,
         33
  FROM crm_lead l
  JOIN (SELECT DISTINCT ON (partner_id) partner_id, critical_pct,
               critical_count, churn_risk, pain_point
        FROM sf_risk_snapshot ORDER BY partner_id, id DESC) s
    ON s.partner_id = l.partner_id
  WHERE l.active
    AND l.partner_id IN (47, 48, 49)
    AND (l.x_critical_pct       IS DISTINCT FROM s.critical_pct
      OR l.x_critical_sku_count IS DISTINCT FROM s.critical_count
      OR l.x_churn_risk         IS DISTINCT FROM s.churn_risk
      OR l.x_last_snapshot      IS NULL
      OR left(COALESCE(l.x_biggest_pain, ''), 20)
         IS DISTINCT FROM left(COALESCE(s.pain_point, ''), 20))

  UNION ALL
  -- D13: bat loi "ghi mot phan" — lead co dau hieu dong bo ma thieu so SKU.
  SELECT 'D13 Khong lead nao co snapshot ma thieu critical_sku_count',
         CASE WHEN count(*) = 0 THEN 'PASS'
              ELSE 'FAIL (' || string_agg(id::text, ',') || ')' END,
         34
  FROM crm_lead
  WHERE active
    AND x_last_snapshot IS NOT NULL
    AND x_critical_sku_count IS NULL

  UNION ALL
  -- D14: phan biet 0 voi NULL. Odoo 18 khong ghi 0.0 neu gia tri cache khong doi
  -- (xem create() trong models/risk_snapshot.py) -> critical_pct tung luu NULL
  -- du API tra ve 0.0. Phep kiem nay chan tai phat.
  SELECT 'D14 critical_count = 0 thi critical_pct = 0 (khong NULL)',
         CASE WHEN count(*) = 0 THEN 'PASS'
              ELSE 'FAIL (' || count(*) || ' ban ghi NULL)' END,
         35
  FROM sf_risk_snapshot
  WHERE critical_count = 0 AND critical_pct IS NULL

-- ------------------------------------- PHASE 2: tac vu don kho (mail.activity)
  UNION ALL
  -- A1: khong the co 2 canh bao DANG MO cung lead + cung tien to (dieu kien a)
  SELECT 'A1  Khong co activity canh bao trung (cung lead + cung tien to)',
         CASE WHEN count(*) = 0 THEN 'PASS'
              ELSE 'FAIL (' || string_agg(g.res_id::text, ',') || ')' END,
         36
  FROM (SELECT res_id,
               CASE WHEN summary LIKE 'L%' THEN 'H' ELSE 'M' END AS tien_to
        FROM mail_activity
        WHERE active
          AND activity_type_id = (SELECT res_id FROM ir_model_data
                                   WHERE module = 'sf_risk_snapshot'
                                     AND name = 'mail_activity_type_don_kho')
        GROUP BY 1, 2
        HAVING count(*) > 1) g

  UNION ALL
  -- A2: han phai dung 3 ngay (high) hoac 7 ngay (medium) so voi ngay tao
  SELECT 'A2  Moi activity canh bao dung han 3 hoac 7 ngay',
         CASE WHEN count(*) = 0 THEN 'PASS'
              ELSE 'FAIL (' || string_agg(id::text, ',') || ')' END,
         37
  FROM mail_activity
  WHERE activity_type_id = (SELECT res_id FROM ir_model_data
                             WHERE module = 'sf_risk_snapshot'
                               AND name = 'mail_activity_type_don_kho')
    AND (date_deadline - create_date::date) NOT IN (3, 7)

  UNION ALL
  -- A3: chong nhieu — toi da 1 canh bao / lead / 7 ngay (dieu kien c)
  SELECT 'A3  Moi lead toi da 1 canh bao trong 7 ngay',
         CASE WHEN count(*) = 0 THEN 'PASS'
              ELSE 'FAIL (' || string_agg(res_id::text, ',') || ')' END,
         38
  FROM (SELECT res_id
        FROM mail_activity
        WHERE activity_type_id = (SELECT res_id FROM ir_model_data
                                   WHERE module = 'sf_risk_snapshot'
                                     AND name = 'mail_activity_type_don_kho')
          AND create_date > now() - interval '7 days'
        GROUP BY 1
        HAVING count(*) > 1) g

  UNION ALL
  -- A4: mail.activity.user_id la required -> khong duoc co dong rong
  SELECT 'A4  Khong activity canh bao nao co user_id rong',
         CASE WHEN count(*) = 0 THEN 'PASS'
              ELSE 'FAIL (' || string_agg(id::text, ',') || ')' END,
         39
  FROM mail_activity
  WHERE activity_type_id = (SELECT res_id FROM ir_model_data
                             WHERE module = 'sf_risk_snapshot'
                               AND name = 'mail_activity_type_don_kho')
    AND user_id IS NULL

  UNION ALL
  -- A0: loai tac vu rieng phai ton tai dung 1 ban ghi, active, co ext id
  SELECT 'A0  mail.activity.type SupplyForge ton tai dung 1 ban ghi',
         CASE WHEN count(*) = 1 AND bool_and(t.active)
              THEN 'PASS' ELSE 'FAIL (' || count(*) || ')' END,
         40
  FROM ir_model_data d
  JOIN mail_activity_type t ON t.id = d.res_id
  WHERE d.module = 'sf_risk_snapshot'
    AND d.name = 'mail_activity_type_don_kho'
    AND d.model = 'mail.activity.type'
    AND (t.name->>'en_US') LIKE 'SupplyForge%'

  UNION ALL
  -- A5 [tang B]: chung minh hanh vi that su chay (co it nhat 1 canh bao duoc sinh)
  SELECT 'A5  Co it nhat 1 activity canh bao duoc sinh ra',
         CASE WHEN count(*) >= 1 THEN 'PASS' ELSE 'FAIL (chua co canh bao nao)' END,
         41
  FROM mail_activity
  WHERE activity_type_id = (SELECT res_id FROM ir_model_data
                             WHERE module = 'sf_risk_snapshot'
                               AND name = 'mail_activity_type_don_kho')

  UNION ALL
  -- A6 [tang A]: muc high phai co note chua DU 2 nhanh (Xa hang / Ngung nhap)
  -- Dem so lan xuat hien cua '<li>' trong note, khong so sanh chuoi tieng Viet
  SELECT 'A6  Note muc high co du 2 nhanh hanh dong',
         CASE WHEN count(*) = 0 THEN 'PASS'
              ELSE 'FAIL (' || string_agg(id::text, ',') || ')' END,
         42
  FROM mail_activity
  WHERE activity_type_id = (SELECT res_id FROM ir_model_data
                             WHERE module = 'sf_risk_snapshot'
                               AND name = 'mail_activity_type_don_kho')
    AND summary LIKE 'L%'
    AND (length(COALESCE(note, '')) - length(replace(COALESCE(note, ''), '<li>', ''))) / 4 < 2

-- ------------------------------- PHASE 3: nhat ky giao dich + chong trung
  UNION ALL
  -- T1: bang phai ton tai va co du cot bat buoc (struct, khong phu thuoc du lieu)
  SELECT 'T1  Bang sf.transaction.log ton tai va du cot bat buoc',
         CASE WHEN to_regclass('public.sf_transaction_log') IS NULL THEN 'FAIL (bang khong ton tai)'
              WHEN count(*) = 11 THEN 'PASS'
              ELSE 'FAIL (thieu cot, chi co ' || count(*) || '/11)' END,
         43
  FROM information_schema.columns
  WHERE table_name = 'sf_transaction_log'
    AND column_name IN ('request_uid', 'event_id', 'attempt_no', 'direction',
                        'endpoint', 'payload_hash', 'status_code', 'error_code',
                        'duration_ms', 'partner_id', 'created_at')

  UNION ALL
  -- T2: ACL phai cho doc + tao, CHAN sua + xoa (lop bao ve 1)
  SELECT 'T2  ACL nhat ky: doc+tao, khong sua, khong xoa',
         CASE WHEN count(*) > 0
               AND bool_and(perm_read AND perm_create
                            AND NOT perm_write AND NOT perm_unlink)
              THEN 'PASS' ELSE 'FAIL' END,
         44
  FROM ir_model_access a JOIN ir_model m ON m.id = a.model_id
  WHERE m.model = 'sf.transaction.log'

  UNION ALL
  -- T3: bat bien dinh dang — dung 0 dong khi bang rong (DB nop bai), va van
  -- dung khi co du lieu test. Day la dang "WHERE vi pham" theo muc 11.
  SELECT 'T3  Moi dong log dung dinh dang (hash 64 hex, status, duration)',
         CASE WHEN count(*) = 0 THEN 'PASS'
              ELSE 'FAIL (' || count(*) || ' dong sai)' END,
         45
  FROM sf_transaction_log
  WHERE request_uid IS NULL OR btrim(request_uid) = ''
     OR direction IS NULL OR endpoint IS NULL OR attempt_no IS NULL
     OR status_code IS NULL OR duration_ms IS NULL
     OR payload_hash IS NULL OR payload_hash !~ '^[0-9a-f]{64}$'

  UNION ALL
  -- T4: bang chung "ghi duoc ca khi loi" — dong >= 400 van phai co hash + error_code
  SELECT 'T4  Dong log cua ca loi van co hash va error_code',
         CASE WHEN count(*) = 0 THEN 'PASS'
              ELSE 'FAIL (' || count(*) || ' dong thieu)' END,
         46
  FROM sf_transaction_log
  WHERE status_code >= 400 AND (payload_hash IS NULL OR error_code IS NULL)

  UNION ALL
  -- T5: chong trung lop 1 o tang CSDL: partial unique index + khong co ma trung
  SELECT 'T5  Partial unique index tren sf_tenant_ref hoat dong',
         CASE
           WHEN (SELECT count(*) FROM pg_indexes
                  WHERE tablename = 'res_partner'
                    AND indexname = 'res_partner_sf_tenant_ref_uniq') = 0
             THEN 'FAIL (thieu partial unique index)'
           WHEN (SELECT count(*) FROM (SELECT sf_tenant_ref FROM res_partner
                                        WHERE sf_tenant_ref IS NOT NULL
                                          AND sf_tenant_ref <> ''
                                        GROUP BY 1 HAVING count(*) > 1) d) > 0
             THEN 'FAIL (co ma tenant trung)'
           ELSE 'PASS'
         END,
         47

  UNION ALL
  -- T6 [tang B]: can du lieu test de chung minh ca 2 endpoint deu duoc ghi
  SELECT 'T6  Ca 2 endpoint deu co log',
         CASE WHEN count(DISTINCT endpoint) >= 2 THEN 'PASS'
              ELSE 'FAIL (' || count(DISTINCT endpoint) || '/2 endpoint)' END,
         48
  FROM sf_transaction_log WHERE direction = 'ai_to_odoo'

  UNION ALL
  -- T7 [tang B]: chung minh request loi cung duoc ghi (khong chi 200)
  SELECT 'T7  Co it nhat 1 dong log status >= 400 (loi cung duoc ghi)',
         CASE WHEN count(*) >= 1 THEN 'PASS' ELSE 'FAIL (chua co dong loi nao)' END,
         49
  FROM sf_transaction_log WHERE status_code >= 400

-- ------------------- PHASE 4: dinh muc theo goi + webhook outbound
  UNION ALL
  -- Q1: du 4 goi voi dung dinh muc. Dang "WHERE vi pham" suy rong: dem so goi
  -- KHOP dung bo 4 cap (ma goi, dinh muc) — thieu/thua/sai deu FAIL.
  SELECT 'Q1  Du 4 goi dinh muc 40/200/1500/100',
         CASE WHEN count(*) = 4
               AND sum(quota_lot) = 1840
               AND bool_and(quota_lot > 0)
              THEN 'PASS'
              ELSE 'FAIL (' || count(*) || ' goi, tong ' || COALESCE(sum(quota_lot), 0) || ')'
         END,
         50
  FROM sf_plan_quota
  WHERE active
    AND ((plan_code = 'BASIC'  AND quota_lot = 40)
      OR (plan_code = 'ADV'    AND quota_lot = 200)
      OR (plan_code = 'ENT'    AND quota_lot = 1500)
      OR (plan_code = 'ADD50K' AND quota_lot = 100))

  UNION ALL
  -- Q2: ERP-YC-06 phai ton tai, co ext id, subject VI, body > 400
  SELECT 'Q2  ERP-YC-06 hop le (subject + body > 400)',
         CASE WHEN count(*) = 1
               AND bool_and(btrim(COALESCE(t.subject->>'vi_VN', '')) <> '')
               AND bool_and(length(COALESCE(t.body_html->>'vi_VN', '')) > 400)
              THEN 'PASS'
              ELSE 'FAIL (' || count(*) || ')'
         END,
         51
  FROM ir_model_data d
  JOIN mail_template t ON t.id = d.res_id
  WHERE d.module = 'sf_risk_snapshot'
    AND d.name = 'mail_template_erp_yc_06'
    AND d.model = 'mail.template'
    AND t.model_id = (SELECT id FROM ir_model WHERE model = 'crm.lead')

  UNION ALL
  -- Q3: bat bien dinh dang cho chieu outbound (0 dong khi chua day lan nao)
  SELECT 'Q3  Khong dong log outbound nao sai dinh dang',
         CASE WHEN count(*) = 0 THEN 'PASS'
              ELSE 'FAIL (' || count(*) || ' dong sai)' END,
         52
  FROM sf_transaction_log
  WHERE direction = 'odoo_to_ai'
    AND (endpoint IS NULL OR payload_hash IS NULL OR duration_ms IS NULL
      OR attempt_no IS NULL OR attempt_no < 1
      OR payload_hash !~ '^[0-9a-f]{64}$')

  UNION ALL
  -- Q4: chi duoc day toi 2 API da dinh nghia trong thiet ke
  SELECT 'Q4  Endpoint outbound chi thuoc 2 API da dinh nghia',
         CASE WHEN count(*) = 0 THEN 'PASS'
              ELSE 'FAIL (' || string_agg(DISTINCT endpoint, ',') || ')' END,
         53
  FROM sf_transaction_log
  WHERE direction = 'odoo_to_ai'
    AND endpoint NOT IN ('/sf/api/entitlement', '/sf/api/quota-credit')

  UNION ALL
  -- Q5 [tang B]: can du lieu test de chung minh ca 2 chieu API deu chay
  SELECT 'Q5  Ca 2 endpoint outbound deu co log that',
         CASE WHEN count(DISTINCT endpoint) >= 2 THEN 'PASS'
              ELSE 'FAIL (' || count(DISTINCT endpoint) || '/2 endpoint)' END,
         54
  FROM sf_transaction_log WHERE direction = 'odoo_to_ai'

  UNION ALL
  -- Q6 [tang B]: chung minh co retry that (attempt_no >= 2)
  SELECT 'Q6  Co it nhat 1 lan retry outbound (attempt_no >= 2)',
         CASE WHEN count(*) >= 1 THEN 'PASS' ELSE 'FAIL (chua co lan retry nao)' END,
         55
  FROM sf_transaction_log
  WHERE direction = 'odoo_to_ai' AND attempt_no >= 2

)
SELECT r.kiem,
       -- Ap dung phan tang: B chi chay tren sf_test, F chi chay tren ban nop
       CASE
         WHEN t.tang = 'B' AND current_database() <> 'sf_test'
           THEN 'SKIP (tang B - chi chay tren sf_test)'
         WHEN t.tang = 'F' AND current_database() <> 'SupplyForceAI'
           THEN 'SKIP (dau van tay - chi chay tren SupplyForceAI)'
         WHEN t.tang IS NULL
           THEN 'LOI CAU HINH (thieu dong vf_tang)'
         ELSE r.ket_qua
       END AS ket_qua,
       r.thu_tu
FROM results r
LEFT JOIN vf_tang t ON t.thu_tu = r.thu_tu
) t;

-- In ket qua kem tang de doi chieu
SELECT r.thu_tu, t.tang, r.kiem, r.ket_qua
FROM vf_results r LEFT JOIN vf_tang t ON t.thu_tu = r.thu_tu
ORDER BY r.thu_tu;

-- =====================================================================
-- 3. TOM TAT — CHAN BAO DAT GIA
-- =====================================================================
\echo ''
\echo '--- 3. TOM TAT ---'

SELECT current_database()                                    AS database,
       -- Pham vi ap dung cua tung database (theo muc 11 cua roadmap)
       CASE WHEN current_database() = 'sf_test' THEN 'A+B'
            ELSE 'A+F' END                                   AS pham_vi_ap_dung,
       count(*)                                              AS so_phep_kiem,
       count(*) FILTER (WHERE r.ket_qua = 'PASS')             AS so_pass,
       count(*) FILTER (WHERE r.ket_qua LIKE 'FAIL%')         AS so_fail,
       count(*) FILTER (WHERE r.ket_qua LIKE 'SKIP%')         AS so_skip,
       count(*) FILTER (WHERE r.ket_qua LIKE 'LOI CAU HINH%') AS so_loi_cau_hinh,
       CASE
         WHEN count(*) <> 55
           THEN '=> KHONG KET LUAN DUOC: chi co ' || count(*) || '/55 phep kiem. Sua loi SQL truoc.'
         WHEN count(*) FILTER (WHERE r.ket_qua LIKE 'LOI CAU HINH%') > 0
           THEN '=> KHONG DAT: co phep kiem thieu dong phan tang trong vf_tang'
         WHEN count(*) FILTER (WHERE r.ket_qua LIKE 'FAIL%') > 0
           THEN '=> KHONG DAT: co ' || count(*) FILTER (WHERE r.ket_qua LIKE 'FAIL%') || ' phep kiem FAIL'
         -- Phep kiem THUOC pham vi ap dung ma bi SKIP = cau hinh sai, khong duoc ket luan DAT
         WHEN count(*) FILTER (
                WHERE r.ket_qua LIKE 'SKIP%'
                  AND t.tang = ANY (CASE WHEN current_database() = 'sf_test'
                                         THEN ARRAY['A', 'B']
                                         ELSE ARRAY['A', 'F'] END)
              ) > 0
           THEN '=> KHONG DAT: phep kiem thuoc pham vi ap dung bi SKIP (sai ten database?)'
         ELSE '=> DAT: ' || count(*) FILTER (WHERE r.ket_qua = 'PASS') || '/55 PASS tren '
              || current_database() || ' (pham vi ' ||
              CASE WHEN current_database() = 'sf_test' THEN 'A+B' ELSE 'A+F' END ||
              ', bo qua ' || count(*) FILTER (WHERE r.ket_qua LIKE 'SKIP%') ||
              ' phep kiem ngoai pham vi)'
       END AS ket_luan
FROM vf_results r
LEFT JOIN vf_tang t ON t.thu_tu = r.thu_tu;

\echo ''
\echo '--- 4. DANH SACH FAIL / SKIP (neu co) ---'
SELECT r.thu_tu, t.tang, r.kiem, r.ket_qua FROM vf_results r
LEFT JOIN vf_tang t ON t.thu_tu = r.thu_tu
WHERE r.ket_qua <> 'PASS' ORDER BY r.thu_tu;

\echo ''
\echo 'Xong.'
