@US-2 @PER-1
Feature: タスクを追加する
  個人の利用者（1 人）として、タスクを追加する。なぜなら、タスクを管理できるから。

  参照元: `docs/02-ux/personas.md`、`docs/01-planning/concept.md`
  関係する制約: なし

  @US-2-AC1
  Scenario: 追加したタスクが一覧に増える
    Given タスクが 1 件ある
    When タスクを 1 件追加する
    Then 一覧に表示されるタスクが 2 件になる

  @US-2-AC2
  Scenario: タスクが 1 件も無い状態から追加する
    Given タスクが 1 件も無い
    When タスクを 1 件追加する
    Then 一覧に表示されるタスクが 1 件になる
