From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enable IPv6 for NixOS.org
Date: Fri, 09 Dec 2016 15:26:57 +0000
Message-ID: <21021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21021
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

AWS is slowly rolling out support for VPC instances to have IPv6 and IPv4 addresses. Currently, the support is only in US-East (Ohio) but when it becomes available in the region nixos.org is hosted in,  we should support it.

http://docs.aws.amazon.com/AWSEC2/latest/UserGuide/using-instance-addressing.html

Users should be able to view the NixOS.org website using IPv6.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21021
