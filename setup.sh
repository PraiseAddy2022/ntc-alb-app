
              #!/bin/bash
              set -xe
              dnf update -y
              dnf install -y httpd
              systemctl start httpd
              systemctl enable httpd

              echo "<html><h1><p>Welcome to Utrains.<br>You are redirected to $(hostname) to see how the load balancer is sharing the traffic.</p></h1></html>" > /var/www/html/index.html
            
