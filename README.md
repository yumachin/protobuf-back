## protoファイルの読み込み


#### 1. リポジトリから、.protoファイルを拝借
```
git submodule add https://github.com/yumachin/proto.git proto
```
#### 1'. もし、このサブモジュール（ある Git リポジトリの中の、別の Git リポジトリを含める仕組み）の中に、また別のサブモジュールが含まれている場合
```
git submodule update --init --recursive
```
#### 2. gem "google-protobuf" を追加 => bundle i
#### 3. protoc を使って、.protoファイルをRubyのクラスに変換(app の下にproto/Proto/*_pb.rb が生成)
```
protoc --ruby_out=./app ./proto/Proto/*.proto
```
#### 4. コントローラーを記述する