From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Amazon_AMIs_seem_to_expect_=E2=89=A5_20GB_of_EBS_storage?=
Date: Mon, 02 May 2016 01:05:33 +0000
Message-ID: <15148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15148
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Amazon EC2 refuses to instantiate NixOS instances with less than 20GB of storage. Clearly the base NixOS install needs a lot less.

Who uploads the NixOS community AMIs and is this 20GB number something that can be set somewhere?
### Steps to reproduce

Go in EC2, try creating an instance with, say, 5GB in EBS storage, you'll get this error:

![image](https://cloud.githubusercontent.com/assets/3359345/14945476/2c453d0e-100a-11e6-9e91-b73ef018f5bf.png)
## Technical details
- AMI name: nixos-16.03.659.011ea84-x86_64-hvm-ebs - ami-ff27a98c

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15148
