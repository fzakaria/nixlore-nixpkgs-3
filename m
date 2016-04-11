From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: New shout configuration produces infinite loop
Date: Mon, 11 Apr 2016 13:03:50 +0000
Message-ID: <14594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14594
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
building the system configuration...
error: infinite recursion encountered, at /home/mdorman/src/nixpkgs/nixos/modules/services/networking/shout.nix:51:7
(use ‘--show-trace’ to show detailed location information)
```
### Steps to reproduce

Check out a tree that includes #14564, attempt to nixos-rebuild

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14594
