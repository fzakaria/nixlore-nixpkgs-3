From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: micro: can't copy text
Date: Wed, 06 Nov 2019 16:18:54 +0000
Message-ID: <72905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72905
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I can select text in the micro editor, but i can't copy it.

**To Reproduce**
Steps to reproduce the behavior:
1. open some textfile with micro
2. select text
3. press CTRL + C
4. press CTRL + V

**Expected behavior**
The selected text should have been copyed and pasted like with any GUI text editor.

**Additional context**
the program supports it https://github.com/zyedidia/micro#features

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.80, NixOS, 19.09.1019.c5aabb0d603 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.1019.c5aabb0d603, nixos-hardware, nixos-unstable-20.03pre200231.7827d3f4497"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Using inside pantheon terminal.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: micro
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72905
