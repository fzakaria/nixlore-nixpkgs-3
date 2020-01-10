From: "Th0rgal" <Th0rgal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Discordpy package broken
Date: Fri, 10 Jan 2020 18:53:22 +0000
Message-ID: <77457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77457
X-GitHub-Login: Th0rgal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I'm unable to build discordpy because the build is flagged as broken. Here is what I get:
```
error: Package ‘python3.7-discord.py-0.16.12’ in /nix/store/549qgbwb5af81xis8dy72krdw44p5w01-nixos-19.09.1776.b926503738c/nixos/pkgs/development/python-modules/discordpy/default.nix:35 is marked as broken, refusing to evaluate.
```

**To Reproduce**
Steps to reproduce the behavior:
1. Install discordpy

**Expected behavior**
It should be built.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - discordpy # https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/python-modules/discordpy
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77457
