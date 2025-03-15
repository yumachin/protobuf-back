class BooksController < ApplicationController
  def index
    books = [
      { email: "test2@test.com", companyName: "テスト2株式会社", deadline: "X月XX日", task: "YYY", submitTo: "ZZZ" },
    ]
    render json: books
  end
end