From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: oh-my-zsh prompt error
Date: Mon, 18 May 2020 19:36:59 +0000
Message-ID: <88088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88088
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

Error on prompt:

```
cdls:cd:1: no such file or directory: -q /nix/store/4fcnmsxa6yyscjh2cak4hlp9w60d8xw5-oh-my-zsh-2020-05-11/share/oh-my-zsh
```

This happens on every prompt.

**To Reproduce**
Steps to reproduce the behavior:

No clue to be honest. I'm assuming just using `zsh` with `oh-my-zsh` should reproduce this.
It started happening after an upgrade today.


**Additional context**
Add any other context about the problem here.

Given the path in the error, I'm guessing this started happening after https://github.com/NixOS/nixpkgs/commit/a9e3b1103cb3ccf2c2a2083055c4d8ff0e8b518c

**Notify maintainers**

@NeQuissimus 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.35, NixOS, 20.09pre226012.b47873026c7 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.09pre226012.b47873026c7"`
 - channels(syd): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- oh-my-zsh

# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/88088
