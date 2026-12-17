data "aws_route53_zone" "main" {
  name = "bigbytecloud.com"
  private_zone = false
}

resource "aws_route53_record" "module-practice" {

  zone_id = data.aws_route53_zone.main.zone_id
  name    = "modules.bigbytecloud.com"
  type    = "CNAME"
  ttl     = 300

  records = [var.alb_dns_name] # dns name is like .id, it is telling terraform to find the dns name of
    #resource resource "aws_lb" "lb-doom".. whatever its dns name is, route53 will use it
  
  
} 