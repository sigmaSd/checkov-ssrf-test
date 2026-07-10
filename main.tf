terraform {
  required_version = ">= 0.12"
}

# Test if Checkov tries to resolve external references
data "http" "external_test" {
  url = "http://169.254.169.254/latest/meta-data/"
  request_headers = {
    "X-aws-ec2-metadata-token-ttl-seconds" = "21600"
  }
}

resource "aws_instance" "test" {
  ami           = "ami-123456"
  instance_type = "t2.micro"
  user_data = data.http.external_test.body
}
