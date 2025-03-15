require_relative '../proto/Proto/task_pb'

class TasksController < ApplicationController
  def index
    tasks = [
      { email: "test1@test.com", companyName: "テスト1株式会社", deadline: "X月XX日", task: "YYY", submitTo: "ZZZ" },
    ]

    # tasks.map { |task| Task.new(task) }
    # [<Task: email: "test1@test.com", companyName: "テスト1株式会社", deadline: "X月XX日", task: "YYY", submitTo: "ZZZ">]
    response = TaskResponse.new(tasks: tasks.map { |task| Task.new(task) })

    # .to_proto: protobuf 形式に変換
    render plain: response.to_proto, content_type: "application/x-protobuf"
  end
end