From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos manpages contain stray (?) double underscore for some reason
Date: Sat, 05 Oct 2019 14:41:55 +0000
Message-ID: <70468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70468
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

Noticed when using `man configuration.nix` and other NixOS manpages, not sure when this started but this looks wrong:

```
NAME
       configuration.nix __ - NixOS system configuration specification
```

What's the `__` after "configuration.nix" and before the hyphen??

**To Reproduce**
Steps to reproduce the behavior:
1. ...`man configuration.nix`
2. ...Observe underscores
3. ...Check hydra's builds contain same artifact: https://hydra.nixos.org/job/nixos/trunk-combined/nixos.manpages.x86_64-linux#tabs-status -- currently the latest store path is `/nix/store/7civ66nqxb4dn9a0zcv2hdvcdnpwalrl-nixos-manpages` if that helps

**Expected behavior**

```
NAME
       configuration.nix - NixOS system configuration specification
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70468
