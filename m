From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sudo stopped working after update to 17.03pre101636.183eeb3
Date: Thu, 23 Feb 2017 23:33:07 +0000
Message-ID: <23126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23126
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
After `nixos-rebuild switch` to 17.03pre101636.183eeb3 (from 1 month old 17.03pre) I have this:
```
$ sudo nixos-rebuild switch
sudo: /run/current-system/sw/bin/sudo must be owned by uid 0 and have the setuid bit set
$ sudo su
sudo: /run/current-system/sw/bin/sudo must be owned by uid 0 and have the setuid bit set
```
basically, sudo stopped working.

When I start new shell, `sudo` works fine. Is this expected behavior?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23126
