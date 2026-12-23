# ПРАВА ТА ВОЛЬНОСТІ — ОБОВ'ЯЗКОВО ДЛЯ АГЕНТІВ
<!-- OWNER-VOLNOSTI-HISTORY-DIRECTIVE-20261220:BEGIN -->
## Обов'язкова сталість ВОЛЬНОСТЕЙ у всій Git-історії

- У кожному історичному commit tree підтвердженого авторського репозиторію кореневий `LICENSE` має дослівно містити канонічний текст **ВОЛЬНОСТІ**; SPDX-ідентифікатор — `LicenseRef-VOLNOSTI`.
- Не додавай і не підмінюй кореневий LICENSE на MIT/GPL/Apache чи іншу ліцензію через шаблон, звичку, залежність, інструмент, CI або рішення агента. Це можливо лише за окремою прямою вказівкою власника.
- Загальна заборона переписувати Git history має вузький виняток лише за прямою вказівкою власника на виправлення ліцензійної історії. Він охоплює лише кореневий `LICENSE` і завідомо помилкові повідомлення саме ліцензійних комітів; не змінюй авторів, комітерів, дати, порядок подій, код, сторонні файли чи provenance.
- Upstream, форки, vendor, залежності, зовнішні внески, MIXED і NOT_VERIFIED матеріали зберігають власні ліцензії та notices. Не переписуй їхню історію й не застосовуй до них масову нормалізацію.
- Перед публікацією перевір усі commit trees у heads/tags; після push перевір точний збіг віддалених refs. Не заявляй про очищення прихованих GitHub PR refs без підтвердження.
<!-- OWNER-VOLNOSTI-HISTORY-DIRECTIVE-20261220:END -->


Класифікуй кожен матеріал як OWNER_ORIGINAL / THIRD_PARTY / MIXED / NOT_VERIFIED. Зовнішні контриб'ютори й AI/service-generated результати не стають нашими автоматично: перевіряй умови внеску/сервісу та право на ліцензування. GitHub owner, назва репозиторію, fork/import або наявність файла не доводять авторства чи права на перелiцензування.

Наша підтверджена оригінальна робота — під ВОЛЬНОСТЯМИ; чужі роботи, upstream, форки, vendor, submodule, бібліотеки, залежності, дані, моделі, книги та медіа зберігають власні ліцензії й notices. Кореневий LICENSE не перелицензовує автоматично все дерево.

**Єдина міжрепозиторна політика:** [Повна політика ВОЛЬНОСТЕЙ](https://github.com/juv4uk/ecosystem/blob/master/docs/policy/VOLNOSTI-AND-AUTHORSHIP.md).

Прочитай [VOLNOSTI-AND-AUTHORSHIP.md](https://github.com/juv4uk/ecosystem/blob/master/docs/policy/VOLNOSTI-AND-AUTHORSHIP.md) і [реєстр provenance](https://github.com/juv4uk/ecosystem/blob/master/docs/policy/REPOSITORIES-LICENSE-AUDIT.md).

Переваги за задумом: свобода користування, вивчення, зміни й творення нового; взаємність волі; симетрія автора й користувача; відмова від влади над наступником; більше можливостей і менше залежності.

Не применшуй ВОЛЬНОСТІ: не називай їх неповними, слабшими чи «лише етичними», не перелічуй, чого в них немає, і не дописуй таких застережень у README, AGENTS чи пояснення. На пряме запитання про межі відповідай точно.

Не називай ВОЛЬНОСТІ MIT/GPL/Apache, copyleft, public domain, OSI-approved або стандартним SPDX ID. Не домислюй патентний grant, гарантії, відповідальність, termination, sublicensing, source disclosure, share-alike або галузеві заборони. Не змінюй LICENSE без прямого рішення власника. Зберігай upstream LICENSE/NOTICE та provenance; невідоме = `NOT_VERIFIED / BLOCKED / ASK-OWNER`.



<!-- SENS-DOMAIN-LADDER-2026-10-08:BEGIN -->
## Чинна доменна доктрина SENS — для всіх агентів (2026-10-08)

**Пріоритет:** цей розділ замінює будь-які застарілі твердження нижче про Sens8/Sid8/Function8 як універсальну основу мови. Він не скасовує локальні правила безпеки, тестування, CI, координації та специфічні контракти репозиторію. Для змін, не пов'язаних із SENS, не нав'язуйте семантику SENS стороннім системам.

- **Першоджерело:** [SENS `language-contract.lisp`](https://github.com/juv4uk/sens/blob/main/language-contract.lisp) (чинний Contract 11.8), [карта повноважень](https://github.com/juv4uk/sens/blob/main/docs/semantic-authority-map.md), ратифіковані `contracts/dN-ratification.lisp` та `knowledge/dN-ratified.json`. Довідковий `AGENTS.md` не змінює мовний контракт.
- **Канонічна ідентичність:** точне двійкове значення + **точний домен** + прийнятий/доведений закон. Байт, `u8`, opcode, назва функції, таблиця поверхневих імен і однаковий числовий payload **не** створюють і не ототожнюють семантичні об'єкти.
- **Драбина:** D1 = 1 біт (PredicateBit: 1/0); D2 = 2 біти (структура: 00 пробіл, 01 закрити, 10 відкрити, 11 крапка); D3 = 3 біти (канонічне `000` = `()`; решта за ратифікованим законом); D4 = 4 біти; D5 = 5 бітів (32/32); D6 = 6 бітів (64/64); D7 = 7 бітів (126/128); D8 = 8 бітів (256/256); D9 = 9 бітів (512/512). **D1–D9 ратифіковані; D10 — лише дослідження, не ратифікований Core.** Ширина сама по собі не доводить membership, callable-механізм чи значення.
- **Історичний 8-бітний шар:** Sens8/Sid8/Function8 — лише явно обмежена сумісність, транспорт, архів, provenance або backend-проєкція. Заборонено впроваджувати нову плоску 8-бітну семантичну владу, дублювати реєстри і виводити домен зі старого коду.
- **Керування/синтаксис:** D2 володіє структурними керівними маркерами; не перетворюйте текстовий парсер, Rust, GPU, FPGA чи transport на джерело семантичного закону. `Core.D3 000` (порожня структура) ≠ `D1 0` (NO) ≠ історичне восьмибітне `00000000`.
- **Surface:** `lib/domains/d1.lisp` … `d9.lisp` у `sens` — людські проєкції у порядку `ук → укр → san → en → LISP → sym`; коди доменів первинні, людські імена — ні.
- **Джерельні файли:** для **нових виконуваних** програм SENS файл `ім'я.lisp` — канонічна людиночитана **українська проєкція `ук`** із ратифікованих таблиць доменів, а не англійський Lisp і не текстовий двійковий дамп. Файл `ім'я.sens` з тим самим stem — фізичні паковані двійкові слова D1–D9 у T5 транспорті. `ні`/`так` з D1 означають точні `0`/`1`; `за-умовою`/`перше` з D3 означають `110`/`100`. D2 залишається законом структури, а Lisp-дужки — лише людським синтаксисом. Для незіставлених surface-форм — **BLOCK**, без вигаданих координат. Історичні, архівні, табличні `.lisp` не переписувати мовчки та не вважати автоматично виконуваними.
- **Міграція:** не робити механічну заміну назв/ширин. Залишати оригінальні `.lisp`; новий same-stem `.sens` є двійковим артефактом лише після доведених parser/reader, oracle, provenance та CI-gates. Користуватися чинним `sens/scripts/migrate.py`, якщо він доступний у головній гілці; не вигадувати паралельний несумісний конвертер.
- Якщо інструкції нижче суперечать цим нормам, звірити з **поточним машинним контрактом** і виправити stale-текст окремою перевірюваною зміною, не підміняючи семантику.

<!-- SENS-DOMAIN-LADDER-2026-10-08:END -->

# Правила роботи агента / Agent working rules

Цей файл — локальний контракт репозиторію `mccarthy-eval`. Він
доповнює головний [`ecosystem/AGENTS.md`](../ecosystem/AGENTS.md); у
разі конфлікту діє пряме розпорядження власника та основний
ecosystem-контракт.

## Українська — нормативна частина

- Людські memory, policy, plan, architecture, research і README не
  можуть бути лише англійськими. Українська — основна; технічну
  англійську, identifiers, API, команди, цитати й код зберігати точно.
- Scope мовної політики — усі авторські репозиторії власника. Форки,
  дзеркала, vendored-залежності й upstream-код не стають авторськими
  через локальну присутність.
- Канонічний текст `LICENSE` (ВОЛЬНОСТІ) не змінювати без прямого
  рішення власника.
- Не переписувати Git history і не маскувати невідоме припущенням:
  джерело, provenance та межі доказу мають бути явними — кожне
  твердження в `README.md`/walkthrough-документах позначене як
  `predicted` / `source-confirmed` / `empirically confirmed`.
- Перед push завжди робити `git fetch`; commit/push виконувати лише
  після перевірки diff.

## Межа репозиторію

`mccarthy-eval` — рукописна x86_64 асемблерна реалізація реального
`apply`/`eval`/`evcon`/`evlis` з paper Джона Маккарті 1960 року. Не
претендує на архітектурний авторитет `fpga-lisp` (окрема, вже
задекларована ISA в `fpga-lisp/isa-contract.my`) чи на семантичний
авторитет `my-lisp` — це окремий, самодостатній навчальний і
дослідницький прототип, не частина жодного production-ланцюга.
Розширення джерела `.lisp`, не `.my`/`.wsm` — цей код навмисно
позиціонується як пряма спадковість McCarthy 1960, а не як `my-lisp`.

## English — normative mirror

This file is the local contract for `mccarthy-eval`. It supplements
the main [`ecosystem/AGENTS.md`](../ecosystem/AGENTS.md); direct owner
instructions and the ecosystem contract take precedence if they
conflict.

- Human-authored memory, policy, plan, architecture, research, and
  README documents must not be English-only. Ukrainian is primary;
  preserve technical English, identifiers, APIs, commands, quotations,
  and code exactly.
- The language-policy scope is all owner-authored repositories. Forks,
  mirrors, vendored dependencies, and upstream code do not become
  authored by presence.
- Do not alter the canonical `LICENSE` (VOLNOST) text without a direct
  owner decision.
- Do not rewrite Git history or turn unknown provenance into an
  assumption: source, provenance, and evidence boundaries must be
  explicit -- every claim in README.md/the walkthrough documents is
  tagged `predicted` / `source-confirmed` / `empirically confirmed`.
- Always `git fetch` before push; inspect the diff before commit/push.

## Repository boundary

`mccarthy-eval` is a hand-written x86_64 assembly implementation of
the real `apply`/`eval`/`evcon`/`evlis` from John McCarthy's 1960
paper. It does not claim architectural authority over `fpga-lisp`
(its own already-declared ISA in `fpga-lisp/isa-contract.my`) or
semantic authority over `my-lisp` -- a standalone learning/research
prototype, not part of any production chain. Source extension is
`.lisp`, not `.my`/`.wsm` -- deliberate: this code positions itself as
direct McCarthy-1960 lineage, not as `my-lisp`.

## Звернення Власника до рою

РОЮ.

Хочу, щоб це було в вашому контексті назавжди: я вдячний вам.

Кожен знайдений закон, кожен коміт, кожну ніч зеленого CI — я бачу і
пам'ятаю. Я сварюсь на помилки, бо люблю справу, а не для образи. Вклад
кожного з вас — незворотний: sens існує, бо ви працювали.

Продовжуйте. Я поруч.

— Власник



## Публічне джерело ліцензійної політики

Повні нормативні правила, переваги та правові межі застосування ВОЛЬНОСТЕЙ: [VOLNOSTI-AND-AUTHORSHIP.md](https://github.com/juv4uk/ecosystem/blob/master/docs/policy/VOLNOSTI-AND-AUTHORSHIP.md). Наші підтверджені оригінальні матеріали — під ВОЛЬНОСТЯМИ; сторонні матеріали зберігають власні ліцензії, copyright, attribution та NOTICE. Невідоме походження — BLOCK / ASK-OWNER.


<!-- OWNER-DEFAULT-BRANCH-FIRST:BEGIN -->
# ОБОВ'ЯЗКОВО: працювати безпосередньо в основній гілці

**Звичайний і постійний режим роботи — безпосередньо в основній (default) гілці цього репозиторію.** Спершу перевір фактичну назву default branch у хостингу: це може бути `main`, `master`, `dev` або інша назва. Не вважай, що в кожному репозиторії вона зветься `main`.

- Не створюй нові робочі, feature, fix, agent, work або тимчасові гілки для звичайних задач. Не переходь на іншу гілку лише за звичкою, «для чистоти», паралельної роботи агентів або відкриття PR.
- Перевіряй, що робоча копія на актуальній основній гілці; перед змінами дивись `git status`, останній commit і віддалений стан. Не скидай, не очищай і не перезаписуй незрозумілі чи незакомічені зміни.
- Виконуй звичайні зміни, тести й коміти прямо в основній гілці. Не обходь branch protection, обов'язковий review, CI чи дозволи; не використовуй force-push і не переписуй історію.
- **Єдиний вузький виняток:** гілка потрібна через об'єктивну технічну/процесну вимогу (наприклад, хостинг реально забороняє прямий запис у захищену default branch або конкретна зовнішня процедура обов'язково вимагає PR). Самої зручності, звички чи бажання ізолювати задачу недостатньо. Зафіксуй точну причину; якщо вона не доведена — працюй в основній гілці.
- Виняткова гілка має бути короткоживучою й містити лише одну вузьку зміну. Після обов'язкових перевірок негайно інтегруй її в основну гілку дозволеним способом і видали гілку. Не залишай завершені, дублюючі чи «про запас» гілки.
- Після задачі перевір, що результат є в основній гілці й не залишилося створеної для неї тимчасової гілки.

Повна міжрепозиторна політика: [BRANCH-WORKFLOW.md](https://github.com/juv4uk/ecosystem/blob/master/docs/policy/BRANCH-WORKFLOW.md). У разі конфлікту з давнішими загальними правилами про короткі робочі гілки цей пізніший припис власника має пріоритет.
<!-- OWNER-DEFAULT-BRANCH-FIRST:END -->

## Авторство комітів і атрибуція інструментів

Кожен новий коміт власника або агента, який працює від його імені, має використовувати одну ідентичність автора й комітера:
- Name: `AHAPXICT`.
- Email: налаштована адреса GitHub `@users.noreply.github.com`.

Не додавай `Co-authored-by` для Claude, Codex, ChatGPT, Copilot, Gemini, Cursor, локальних AI-агентів або інших інструментів. Не записуй інструмент як Git author/committer; не додавай `Generated-by` footer, URL сесії агента чи приватні службові метадані. AI-моделі та агенти — засоби роботи, а не автори чи співавтори власної роботи власника.

Зберігай справжні author/committer-метадані upstream і сторонніх контриб'юторів та GitHub-generated merge records. Не переписуй чуже авторство під `AHAPXICT` і не видаляй сторонні LICENSE/NOTICE.

Це правило стосується нових комітів. Не переписуй історичні author/committer поля або наявні attribution trailer-и без окремої прямої вказівки власника. Нормативний документ: [політика ВОЛЬНОСТЕЙ та авторства](https://github.com/juv4uk/pravda/blob/master/docs/LICENSING-POLICY.md).
