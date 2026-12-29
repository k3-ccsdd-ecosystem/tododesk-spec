@US-1 @PER-1
Feature: タスクの一覧を見る
  個人の利用者（1 人）として、タスクの一覧を見る。なぜなら、タスクを管理できるから。

  参照元: `docs/02-ux/personas.md`、`docs/01-planning/concept.md`
  関係する制約: なし

  @US-1-AC1
  Scenario: 登録されているタスクが一覧に表示される
    Given タスクが 2 件ある
    When タスクの一覧を見る
    Then その 2 件のタスクが一覧に表示される

  # 企画書に無い振る舞い
  @US-1-AC2
  Scenario: タスクが無いときは一覧に何も表示されない
    Given タスクが 1 件も無い
    When タスクの一覧を見る
    Then タスクが 1 件も表示されない
