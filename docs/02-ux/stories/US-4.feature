@US-4 @PER-1
Feature: タスクを削除する
  個人の利用者（1 人）として、タスクを削除する。なぜなら、タスクを管理できるから。

  参照元: `docs/02-ux/personas.md`、`docs/01-planning/concept.md`
  関係する制約: なし

  @US-4-AC1
  Scenario: 削除したタスクが一覧から消える
    Given タスクが 2 件ある
    When そのうち 1 件を削除する
    Then 一覧に表示されるタスクが 1 件になる

  # 企画書に無い振る舞い
  @US-4-AC2
  Scenario: 最後の 1 件を削除すると一覧に何も表示されない
    Given タスクが 1 件ある
    When そのタスクを削除する
    Then タスクが 1 件も表示されない
