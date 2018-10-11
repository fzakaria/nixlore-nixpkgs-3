From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: AMI release for 18.09
Date: Thu, 11 Oct 2018 18:36:06 +0000
Message-ID: <48222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48222
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

We don't seem to have AMIs for NixOS 18.09. Have these been released?

 - [x] Upload AMIs
 - [x] Add AMI's to master branch `nixos/modules/virtualisation/ec2-amis.nix`
 - [x] Backport to release-18.09

### Steps to reproduce

Have a look at [nixpkgs master](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/ec2-amis.nix#L260)

This solves out of memory errors during copy-closure during deployment.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48222
