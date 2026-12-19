mock_provider "aws" {}
run "network_contract" {
  command = plan
  assert {
    condition     = length(aws_subnet.public) == 2 && length(aws_subnet.private) == 2
    error_message = "Default topology must span two public and two private subnets."
  }
  assert {
    condition     = alltrue([for subnet in aws_subnet.public : !subnet.map_public_ip_on_launch])
    error_message = "No automatic public IPv4 assignment."
  }
}
