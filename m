From: "DzmitrySudnik" <DzmitrySudnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: AMI release for 19.09
Date: Mon, 28 Oct 2019 01:25:23 +0000
Message-ID: <72132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72132
X-GitHub-Login: DzmitrySudnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
There is no AWS AMI for NixOS 19.09.

**To Reproduce**
Steps to reproduce the behavior:
1. Check https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/ec2-amis.nix
or
2. Try find it in AWS AMI console

**Expected behavior**
19.09 is created and uploaded to AWS

**Additional context**
I built my own AMI for 19.09 and it behaves weird: can't connect with openssl to any hosts with AWS certificates. I might create a separate issue for this case when I get more information, but at first I just wanted to test it from an official NixOS 19.09 AMI and was surprised that it doesn't exist.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72132
