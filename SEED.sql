USE testdb;

-- =========================================================
-- MỞ RỘNG SEED DATA (CHẠY TIẾP SAU BỘ ĐẦU)
-- Giả định bộ đầu đã tạo:
--   Department: 1..5
--   Position: 1..4
--   Account: 1..8
--   Group: 1..5
--   TypeQuestion: 1..2
--   CategoryQuestion: 1..5
--   Question: 1..6
--   Answer: 1..11
--   Exam: 1..4
-- =========================================================
SELECT * FROM department;
-- 1. Department (6..12)
INSERT INTO Department (DepartmentName) VALUES
                                            ('DevOps & Cloud'),
                                            ('Data Engineering'),
                                            ('Security'),
                                            ('Customer Success'),
                                            ('Finance & Legal'),
                                            ('Mobile Platform'),
                                            ('R&D Lab');
INSERT IGNORE INTO `Position` (PositionID, PositionName) VALUES
                                                             (1, 'Dev'),
                                                             (2, 'Test'),
                                                             (3, 'Scrum Master'),
                                                             (4, 'PM');

-- 2. Account (9..24) - giữ Email, Username, FullName <= 30 ký tự
INSERT INTO `Account` (Email, Username, FullName, DepartmentID, PositionID, CreateDate) VALUES
                                                                                            ('lam.do@test.vn', 'lam.do', 'Do Hoang Lam', 6, 1, '2025-05-01'),
                                                                                            ('minh.pham@test.vn', 'minh.pham', 'Pham Quang Minh', 7, 1, '2025-05-04'),
                                                                                            ('nam.ngo@test.vn', 'nam.ngo', 'Ngo Duc Nam', 8, 2, '2025-05-08'),
                                                                                            ('oanh.le@test.vn', 'oanh.le', 'Le Kim Oanh', 1, 2, '2025-05-12'),
                                                                                            ('phuc.tran@test.vn', 'phuc.tran', 'Tran Anh Phuc', 6, 3, '2025-05-16'),
                                                                                            ('quynh.vu@test.vn', 'quynh.vu', 'Vu Thanh Quynh', 9, 4, '2025-05-20'),
                                                                                            ('son.nguyen@test.vn', 'son.nguyen', 'Nguyen Minh Son', 7, 1, '2025-05-25'),
                                                                                            ('tam.hoang@test.vn', 'tam.hoang', 'Hoang Thi Tam', 2, 2, '2025-06-01'),
                                                                                            ('tuan.bui@test.vn', 'tuan.bui', 'Bui Minh Tuan', 10, 4, '2025-06-04'),
                                                                                            ('uyen.dang@test.vn', 'uyen.dang', 'Dang Ngoc Uyen', 3, 3, '2025-06-08'),
                                                                                            ('viet.do@test.vn', 'viet.do', 'Do Thanh Viet', 11, 1, '2025-06-12'),
                                                                                            ('xuan.le@test.vn', 'xuan.le', 'Le Minh Xuan', 12, 1, '2025-06-16'),
                                                                                            ('yen.pham@test.vn', 'yen.pham', 'Pham Hai Yen', 4, 2, '2025-06-20'),
                                                                                            ('zack.tran@test.vn', 'zack.tran', 'Tran Gia Zack', 5, 4, '2025-06-25'),
                                                                                            ('anh.vo@test.vn', 'anh.vo', 'Vo Tuan Anh', 6, 1, '2025-07-01'),
                                                                                            ('bao.truong@test.vn', 'bao.truong', 'Truong Gia Bao', 7, 3, '2025-07-05');
SELECT * FROM account;
-- 3. Group (6..12)
INSERT INTO `Group` (GroupName, CreatorID, CreateDate) VALUES
                                                           ('API Gateway', 9, '2025-05-05'),
                                                           ('Data Warehouse', 10, '2025-05-10'),
                                                           ('PenTest Guild', 11, '2025-05-15'),
                                                           ('Mobile Release', 13, '2025-05-22'),
                                                           ('Incident Response', 16, '2025-06-02'),
                                                           ('Performance Lab', 15, '2025-06-14'),
                                                           ('Architecture RFC', 4, '2025-06-28');
SELECT * FROM `group`;
SELECT GroupID, GroupName FROM `Group` ORDER BY GroupID;

-- 4. GroupAccount (bổ sung thành viên, tránh trùng PK (GroupID, AccountID))
INSERT INTO GroupAccount (GroupID, AccountID, JoinDate) VALUES
                                                            (1, 1,  '2025-02-10 09:00:00'),
                                                            (1, 3,  '2025-03-05 14:00:00'),
                                                            (1, 5,  '2025-03-03 10:15:00'),
                                                            (1, 9,  '2025-05-06 09:00:00'),
                                                            (1, 12, '2025-05-13 10:00:00'),

                                                            (2, 2,  '2025-02-15 08:30:00'),
                                                            (2, 6,  '2025-03-18 11:20:00'),
                                                            (2, 10, '2025-05-11 10:30:00'),
                                                            (2, 15, '2025-05-26 09:20:00'),

                                                            (3, 3,  '2025-03-01 09:00:00'),
                                                            (3, 4,  '2025-03-02 16:45:00'),
                                                            (3, 11, '2025-05-16 13:00:00'),
                                                            (3, 12, '2025-05-14 11:00:00'),

                                                            (4, 4,  '2025-03-20 13:00:00'),
                                                            (4, 8,  '2025-04-20 15:10:00'),
                                                            (4, 13, '2025-05-23 09:00:00'),
                                                            (4, 14, '2025-05-24 10:15:00'),

                                                            (5, 1,  '2025-04-11 09:30:00'),
                                                            (5, 2,  '2025-04-11 09:35:00'),
                                                            (5, 7,  '2025-04-10 08:00:00'),
                                                            (5, 15, '2025-06-15 09:40:00'),

                                                            (6, 6,  '2025-05-08 08:20:00'),
                                                            (6, 9,  '2025-05-07 09:15:00'),
                                                            (6, 10, '2025-05-12 11:00:00'),
                                                            (6, 14, '2025-06-01 15:45:00');
-- 5. CategoryQuestion (6..11)
INSERT INTO CategoryQuestion (CategoryName) VALUES
                                                ('Database Design'),
                                                ('Docker & K8s'),
                                                ('Security & Auth'),
                                                ('System Design'),
                                                ('Redis & Caching'),
                                                ('Git & CI/CD');
SELECT * FROM categoryquestion;

INSERT IGNORE INTO TypeQuestion (TypeName) VALUES
                                               ('Essay'),
                                               ('Multiple-Choice');
SELECT * FROM typequestion;
-- 6. Question (7..30)
INSERT INTO Question (Content, CategoryID, TypeID, CreatorID, CreateDate) VALUES
                                                                              ('Phan biet INNER JOIN va LEFT JOIN trong SQL.', 1, 1, 1, '2025-05-01 08:30:00'),
                                                                              ('Cau lenh nao dung de loai bo ban ghi trung lap?', 1, 2, 1, '2025-05-01 09:00:00'),
                                                                              ('Trinh bay co che hoat dong cua Index (B-Tree).', 1, 1, 2, '2025-05-03 14:20:00'),
                                                                              ('Isolation Level REPEATABLE READ trong InnoDB ngan chan duoc loi nao?', 1, 2, 10, '2025-05-14 09:50:00'),
                                                                              ('Deadlock trong SQL xay ra khi nao va DB xu ly ra sao?', 1, 1, 10, '2025-05-20 08:20:00'),
                                                                              ('Lenh nao dung de xem execution plan trong MySQL?', 1, 2, 15, '2025-05-22 10:55:00'),

                                                                              ('N+1 Query Problem trong ORM la gi va cach xu ly?', 2, 1, 1, '2025-05-17 13:30:00'),
                                                                              ('Phan biet Unit Test, Integration Test va End-to-End Test.', 2, 1, 2, '2025-06-01 08:15:00'),
                                                                              ('Khac biet giua ArrayList va LinkedList trong Java la gi?', 2, 2, 5, '2025-06-02 09:10:00'),
                                                                              ('String, StringBuilder va StringBuffer khac nhau ra sao?', 2, 2, 5, '2025-06-02 09:40:00'),

                                                                              ('Vong doi cua mot Bean trong Spring mac dinh la gi?', 3, 2, 5, '2025-05-02 10:15:00'),
                                                                              ('So sanh @Transactional propagation REQUIRED va REQUIRES_NEW.', 3, 1, 5, '2025-05-28 11:45:00'),
                                                                              ('DispatcherServlet trong Spring MVC hoat dong theo luong nao?', 3, 1, 1, '2025-06-03 10:00:00'),
                                                                              ('Khac biet giua @Component, @Service va @Repository la gi?', 3, 2, 3, '2025-06-03 10:30:00'),

                                                                              ('Giao thuc nao hoat dong o tang Transport theo mo hinh OSI?', 4, 2, 3, '2025-05-04 11:00:00'),
                                                                              ('So sanh TCP 3-way handshake va TLS handshake.', 4, 1, 3, '2025-05-23 13:10:00'),
                                                                              ('DNS A record va CNAME record khac nhau o diem nao?', 4, 2, 9, '2025-06-04 14:00:00'),
                                                                              ('Subnet mask /26 chia duoc bao nhieu mang con hop le?', 4, 2, 9, '2025-06-04 14:20:00'),

                                                                              ('Vai tro chinh cua Scrum Master trong Sprint la gi?', 5, 1, 4, '2025-05-05 16:00:00'),
                                                                              ('Story Points trong Scrum dung de do luong gi?', 5, 2, 4, '2025-05-27 10:30:00'),
                                                                              ('Khac biet giua Sprint Review va Sprint Retrospective la gi?', 5, 2, 7, '2025-06-05 09:00:00'),
                                                                              ('Definition of Done (DoD) khac Acceptance Criteria ra sao?', 5, 1, 7, '2025-06-05 09:30:00'),

                                                                              ('Chuan hoa 3NF khac gi so voi BCNF trong thiet ke CSDL?', 6, 1, 10, '2025-05-08 09:00:00'),
                                                                              ('Soft Delete va Hard Delete khac nhau o khia canh nao?', 6, 2, 10, '2025-05-29 14:15:00'),
                                                                              ('Khi nao nen dung Composite Index thay vi nhieu Single Index?', 6, 2, 15, '2025-05-09 10:15:00'),
                                                                              ('Surrogate Key va Natural Key khac nhau o diem nao?', 6, 1, 8, '2025-06-06 11:00:00');

-- 7. Answer (mỗi câu 7..30 đều có ít nhất 2 đáp án, có đáp án đúng)
INSERT INTO Answer (QuestionID, Content, IsCorrect) VALUES
                                                        (1,  'INNER JOIN lay giao nhau; LEFT JOIN lay toan bo bang trai va phan khop bang phai.', TRUE),
                                                        (1,  'Ca hai deu tra ve tich Descartes.', FALSE),
                                                        (2,  'DISTINCT', TRUE),
                                                        (2,  'UNIQUE KEY', FALSE),
                                                        (2,  'GROUP BY ONLY', FALSE),
                                                        (3,  'Cau truc cay can bang giup giam so lan doc trang dia khi tim kiem.', TRUE),
                                                        (3,  'Chi dung cho du lieu khong co khoa chinh.', FALSE),
                                                        (4,  'Dirty read va non-repeatable read.', TRUE),
                                                        (4,  'Chi ngan chan phantom read tren moi engine.', FALSE),
                                                        (5,  'Cho vong doi khoa; engine chon 1 transaction lam victim va rollback.', TRUE),
                                                        (5,  'Chi xay ra khi dung SELECT.', FALSE),
                                                        (6,  'EXPLAIN hoac EXPLAIN ANALYZE.', TRUE),
                                                        (6,  'SHOW GRANTS.', FALSE),
                                                        (7,  '1 query lay danh sach + N query con; khac phuc bang JOIN FETCH hoac batch.', TRUE),
                                                        (7,  'Loi thieu bo nho heap cua JVM.', FALSE),
                                                        (8,  'Unit test tung ham; Integration test lien ket; E2E test luong nguoi dung.', TRUE),
                                                        (8,  'E2E test khong can moi truong.', FALSE),
                                                        (9,  'ArrayList truy cap chi so O(1); LinkedList chen/xoa dau danh sach linh hoat hon.', TRUE),
                                                        (9,  'Ca hai deu dong bo hoa san.', FALSE),
                                                        (10, 'String bat bien; StringBuilder nhanh khong thread-safe; StringBuffer thread-safe.', TRUE),
                                                        (10, 'StringBuffer luon nhanh hon StringBuilder.', FALSE),
                                                        (11, 'Singleton', TRUE),
                                                        (11, 'Prototype', FALSE),
                                                        (12, 'REQUIRED dung transaction hien tai; REQUIRES_NEW mo transaction moi.', TRUE),
                                                        (12, 'REQUIRES_NEW luon rollback transaction cha.', FALSE),
                                                        (13, 'Nhan request -> tim HandlerMapping -> goi Controller -> tra View/Response qua ViewResolver.', TRUE),
                                                        (13, 'Bo qua Controller va goi thang JDBC.', FALSE),
                                                        (14, '@Component tong quat; @Service tang nghiep vu; @Repository tang truy cap du lieu.', TRUE),
                                                        (14, 'Ca ba deu bat buoc phai co trong JPA entity.', FALSE),
                                                        (15, 'TCP va UDP', TRUE),
                                                        (15, 'HTTP va DNS', FALSE),
                                                        (16, 'TCP thiet lap ket noi; TLS thuong luong khoa va xac thuc ma hoa.', TRUE),
                                                        (16, 'TLS thay the hoan toan UDP.', FALSE),
                                                        (17, 'A record tro toi IPv4; CNAME tro toi mot ten mien khac.', TRUE),
                                                        (17, 'CNAME dung duoc cho moi record o zone apex.', FALSE),
                                                        (18, '62 host hop le (2^(32-26) - 2).', TRUE),
                                                        (18, '254 host hop le.', FALSE),
                                                        (19, 'Go bo tro ngai va dam bao quy trinh Scrum duoc tuan thu.', TRUE),
                                                        (19, 'Phan cong KPI ca nhan va cham cong.', FALSE),
                                                        (20, 'Do phuc tap, khoi luong va rui ro tuong doi cua task.', TRUE),
                                                        (20, 'So gio lam viec thuc te tinh theo dong ho.', FALSE),
                                                        (21, 'Sprint Review review san pham voi stakeholder; Retrospective cai tien quy trinh team.', TRUE),
                                                        (21, 'Hai buoi nay giong nhau hoan toan.', FALSE),
                                                        (22, 'DoD la tieu chuan chung moi item; Acceptance Criteria la dieu kien rieng cho tung story.', TRUE),
                                                        (22, 'Acceptance Criteria do Scrum Master tu viet.', FALSE),
                                                        (23, 'BCNF chat hon 3NF vi loai bo moi phu thuoc ham khong phai khoa.', TRUE),
                                                        (23, '3NF chat hon BCNF trong moi truong hop.', FALSE),
                                                        (24, 'Soft Delete danh dau flag/deleted_at; Hard Delete xoa vat ly khoi bang.', TRUE),
                                                        (24, 'Soft Delete khong ton dung luong.', FALSE),
                                                        (25, 'Khi thuong filter/sort theo nhieu cot cung luc theo dung thu tu.', TRUE),
                                                        (25, 'Khi bang chi co duoi 100 dong.', FALSE),
                                                        (26, 'Surrogate Key la khoa gia/tu tang; Natural Key co y nghia trong nghiep vu.', TRUE),
                                                        (26, 'Natural Key khong bao gio duoc phep thay doi.', FALSE);
-- 8. Exam (5..12)
INSERT INTO Exam (Code, Title, CategoryID, Duration, CreatorID, CreateDate) VALUES
                                                                                ('SQL-01',   'Kiem tra SQL Co ban',             1, 45, 1,  '2025-05-10 08:00:00'),
                                                                                ('SQL-02',   'Indexing, Lock & Execution Plan', 1, 60, 10, '2025-05-24 09:00:00'),
                                                                                ('JAVA-01',  'Java Core, ORM & Testing',        2, 60, 5,  '2025-06-03 13:00:00'),
                                                                                ('SPR-01',   'Spring Core, MVC & Transaction',  3, 60, 5,  '2025-06-06 09:00:00'),
                                                                                ('NET-01',   'Mang may tinh & Giao thuc',       4, 45, 3,  '2025-06-08 14:00:00'),
                                                                                ('SCRUM-01', 'Quy trinh Agile & Scrum',         5, 40, 4,  '2025-06-10 15:00:00'),
                                                                                ('DB-01',    'Chuan hoa CSDL & Thiet ke khoa',  6, 50, 10, '2025-06-12 08:30:00'),
                                                                                ('ALL-01',   'Tong hop Fullstack & Backend',    2, 90, 1,  '2025-06-15 10:00:00');

-- 9. ExamQuestion (PK kép: ExamID, QuestionID)
INSERT INTO ExamQuestion (ExamID, QuestionID) VALUES
-- Exam 1: SQL-01 (Category 1)
(1, 1), (1, 2), (1, 3),

-- Exam 2: SQL-02 (Category 1)
(2, 3), (2, 4), (2, 5), (2, 6),

-- Exam 3: JAVA-01 (Category 2)
(3, 7), (3, 8), (3, 9), (3, 10),

-- Exam 4: SPR-01 (Category 3)
(4, 11), (4, 12), (4, 13), (4, 14),

-- Exam 5: NET-01 (Category 4)
(5, 15), (5, 16), (5, 17), (5, 18),

-- Exam 6: SCRUM-01 (Category 5)
(6, 19), (6, 20), (6, 21), (6, 22),

-- Exam 7: DB-01 (Category 6)
(7, 23), (7, 24), (7, 25), (7, 26),

-- Exam 8: ALL-01 (Tổng hợp)
(8, 1), (8, 2), (8, 5), (8, 7), (8, 9),
(8, 11), (8, 12), (8, 15), (8, 19), (8, 23), (8, 25);