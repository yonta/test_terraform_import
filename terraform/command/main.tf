terraform {
  required_version = ">= 1.3"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0"
    }
  }
}

provider "aws" {
  region = "ap-northeast-1"
}

# 試した手順メモ
#
# 1. AWS コンソールから S3 バケット "tf-import-demo-yonta-sandbox" を作成する
# 2. terraform init を実行して、Terraform の初期化を行う
# 3. terraform plan を実行するとここでは差分が出る
# 4. 以下のコマンドを実行する
#    terraform import aws_s3_bucket.demo "tf-import-demo-yonta-sandbox"
# 5. terraform plan を再度実行すると差分がなくなる
# 6. 以下のコマンドを再度実行する
#    terraform import aws_s3_bucket.demo "tf-import-demo-yonta-sandbox"
#    Error: Resource already managed by Terraform となる
# 7. AWS コンソールから S3 バケット "tf-import-demo-yonta-sandbox" にタグをつける
# 8. terraform plan を実行すると差分が出る
# 9. terraform apply を実行して、タグ無しを反映させる
# 10. terrafomr destroy を実行して、S3 バケットを削除する
resource "aws_s3_bucket" "demo" {
  bucket = "tf-import-demo-yonta-sandbox"
}
