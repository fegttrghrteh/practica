# INC-02 · Отчёт компании

## 1. Компания, участники, варианты и роли
- Компания: ServicePro / Сервисный участок №2
- Вариант: 3.2, код SP-32
- Объект: схема s2_sp, таблица s2_sp.work_orders
- Роли: s2_reader, s2_editor
- Участник: SP-32, роль «Диагностика и гипотезы»

## 2. Обращение: время, ожидаемая политика, фактическое поведение
- Время: 16.12.2026 ~08:00 UTC (по ответу API).
- Ожидаемая политика S2-02:
  - s2_reader: SELECT; INSERT/UPDATE/DELETE запрещены.
  - s2_editor: SELECT/INSERT/UPDATE; DELETE запрещён.
- Фактически: у s2_reader появился INSERT на s2_sp.work_orders.

## 3. Масштаб и исходные проверки (до изменения)
До исправления:
- has_table_privilege: r_sel=t, r_ins=t, r_upd=f, r_del=f, e_sel=t, e_ins=t, e_upd=t, e_del=f.
- \dp s2_sp.work_orders: s2_reader=ar/labuser, s2_editor=arw/labuser.
- role_table_grants: у s2_reader SELECT и INSERT; у s2_editor SELECT, INSERT, UPDATE.
- DELETE у учебных ролей отсутствует.
- /api/health: HTTP 200, {"status":"ok","database":"connected","service":"pm01-tickets"}.
- /api/info: HTTP 200, variant 3.2, unit_code SP-32.

Масштаб: затронуты только s2_sp.work_orders и роль s2_reader; лишняя привилегия — INSERT.

## 4. Гипотезы, команды, факты и выводы

| Гипотеза | Команда / действие | Наблюдение | Вывод |
|---|---|---|---|
| У s2_reader лишнии права | has_table_privilege, \dp, role_table_grants | r_ins=t; s2_reader=ar/labuser; INSERT у s2_reader | подтверждена |
| у s2_editor лишнии права | has_table_privilege, role_table_grants | e_sel=t, e_ins=t, e_upd=t, e_del=f | оправергнуто |
| DELETE не выдан | has_table_privilege, \dp | r_del=f, e_del=f | подтверждена |
| Права не через PUBLIC | \dp, role_table_grants | grant только от labuser к ролям | подтверждена |

## 5. Установленная причина и её доказательство
Причина: роли s2_reader выдан лишний INSERT на s2_sp.work_orders.
Доказательство: has_table_privilege r_ins=t; \dp s2_reader=ar/labuser; role_table_grants содержит s2_reader | INSERT | work_orders.

## 6. Минимальное исправление и обоснование
Выполнено:
REVOKE INSERT ON s2_sp.work_orders FROM s2_reader;
Обоснование: отзывается ровно одна лишняя привилегия, остальные права и данные не меняются.

## 7. Повторные проверки разрешения и отказа, API, итог
После исправления:
- has_table_privilege: r_sel=t, r_ins=f, r_upd=f, r_del=f, e_sel=t, e_ins=t, e_upd=t, e_del=f.
- role_table_grants: у s2_reader только SELECT; у s2_editor SELECT/INSERT/UPDATE; DELETE нет.
- /api/health: HTTP 200.
- /api/info: HTTP 200, SP-32.
Итог: разрешённые операции сохранены, запрещённые запрещены.

## 8. Рекомендации и личный вклад
Рекомендации: сверять права с матрицей S2-02 после любых патчей; не использовать GRANT ALL.
Личный вклад SP-32: собраны факты до/после, проверены гипотезы, подтверждена причина, выполнено исправление и повторные проверки.