# ЛІЦЕНЗІЯ ТА ПОХОДЖЕННЯ — ОБОВ'ЯЗКОВО ДЛЯ АГЕНТІВ

Наш підтверджений оригінальний авторський внесок — під ВОЛЬНІСТЮ; чужі роботи, upstream, форки, vendor, submodule, бібліотеки, залежності, дані, моделі, книги та медіа зберігають власні ліцензії й notices. Кореневий LICENSE не перелицензовує автоматично все дерево.

Прочитай [міжрепозиторну політику ВОЛЬНОСТІ](https://github.com/juv4uk/pravda/blob/master/VOLNOST-POLICY.md) і [реєстр provenance](https://github.com/juv4uk/ecosystem/blob/master/docs/policy/REPOSITORIES-LICENSE-AUDIT.md).

Переваги за задумом: свобода користування, вивчення, зміни й творення нового; взаємність волі; симетрія автора й користувача; відмова від влади над наступником; більше можливостей і менше залежності. Це цінності, не юридичні гарантії.

Не називай ВОЛЬНІСТЬ MIT/GPL/Apache, copyleft, public domain, OSI-approved або стандартним SPDX ID. Не домислюй патентний grant, гарантії, відповідальність, termination, sublicensing, source disclosure, share-alike або галузеві заборони. Не змінюй LICENSE без прямого рішення власника. Зберігай upstream LICENSE/NOTICE та provenance; невідоме = `BLOCKED / ASK-OWNER`.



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
- Канонічний текст `LICENSE` (ВОЛЬНІСТЬ) не змінювати без прямого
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

<!-- VOLNOST-AGENT-POLICY:BEGIN -->
## ВОЛЬНІСТЬ та походження — обов'язково перед роботою

**Наша підтверджена оригінальна авторська робота — під ВОЛЬНІСТЮ. Чужі твори — під власними ліцензіями їхніх правовласників.** Не проси власника повторювати це правило для кожного завдання.

Канон — п'ять речень у кореневому `LICENSE`. Цей текст не доповнювати й не переписувати без прямого рішення власника. Повне пояснення принципів, переваг, юридичних меж і процедур: [VOLNOST-POLICY.md](https://github.com/juv4uk/pravda/blob/master/VOLNOST-POLICY.md); міжрепозиторна політика: [VOLNOST-AND-AUTHORSHIP.md](https://github.com/juv4uk/ecosystem/blob/master/docs/policy/VOLNOST-AND-AUTHORSHIP.md).

**Переваги задуму:** коротка зрозуміла людська мова; пряме визнання користування, вивчення, зміни й творення нового; взаємність волі; свобода без панування; прагнення залишати наступникам більше можливостей і менше залежності; однаковий моральний принцип для автора й отримувача. Це переваги та цінності тексту, а не додаткові юридичні гарантії.

Кореневий `LICENSE` не означає, що кожен файл у дереві є авторським. Upstream, форки, дзеркала, vendor, бібліотеки, залежності, підмодулі, датасети, моделі, ваги, тексти, медіа й контент контриб'юторів зберігають власні LICENSE, SPDX, copyright, NOTICE та provenance. Не видаляй і не замінюй їх.

Не домислюй окремих умов щодо продажу чи форм комерційного розповсюдження, закритих похідних, субліцензування, атрибуції, патентів, гарантій, відповідальності, строку, території, припинення чи сумісності. П'ять речень не деталізують ці механізми. Не називай ВОЛЬНІСТЬ MIT/GPL/Apache, copyleft/non-copyleft, public domain, OSI-approved або стандартним SPDX license ID. `LicenseRef-Volnist` — custom SPDX LicenseRef, не стандартний ідентифікатор; використовуй його лише там, де він локально визначений і відповідає точному тексту LICENSE. Чернетки VEPL/HFL не є чинними умовами.

Перед копіюванням, перенесенням або релізом перевіряй походження конкретних файлів. Невідоме право чи джерело — `NOT_VERIFIED` / `BLOCKED`; не вгадуй і не перелiцензовуй. Ескалюй лише конкретну невирішену колізію авторства чи дозволу.

<!-- VOLNOST-AGENT-POLICY:END -->



## Ліцензія та походження — обов'язково

Канонічна політика власника: https://github.com/juv4uk/pravda/blob/master/VOLNOST-POLICY.md

- Наші підтверджено оригінальні авторські матеріали — під «ВОЛЬНІСТЮ». Сторонній код, upstream-файли, форки, імпортовані дерева, залежності, дані, моделі, ваги й інші запозичені матеріали залишаються під власними ліцензіями, copyright і NOTICE.
- Власник репозиторію або GitHub-акаунта, факт імпорту чи розміщення файла в нашому дереві не доводять авторство та право на переліцензування.
- Перед копіюванням встанови походження, версію джерела, точні умови LICENSE/NOTICE і межу авторської частини. У змішаному репозиторії не поширюй «ВОЛЬНІСТЬ» на все дерево автоматично.
- Зберігай upstream LICENSE, copyright, attribution, NOTICE та інші вимоги без змін. Не став LicenseRef-Volnist на сторонні файли.
- Невідоме походження або право = BLOCK. Не копіюй, не коміть і не публікуй, доки власник не вирішить питання.
- Канонічний LICENSE/VOLNOST.md незмінний без окремого прямого рішення. PACTA — етична філософія, не юридичний текст; VEPL 1.0 у pravda/license — не прийнятий експериментальний драфт, а не чинна ліцензія.
- Не заявляй OSI approval, SPDX listing чи автоматичну сумісність із GPL/MIT/Apache. Переваги «ВОЛЬНОСТІ» — короткість, зрозумілість, взаємність, свобода вивчати/змінювати/творити й недопущення панування; це етичні цінності, не гарантії неврегульованих юридичних умов.
