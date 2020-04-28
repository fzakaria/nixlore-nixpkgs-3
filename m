From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bcachefs-tools fails to build
Date: Tue, 28 Apr 2020 20:49:49 +0000
Message-ID: <86252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86252
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`bcachefs-tools` fails to build in `master`

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-build "<nixpkgs>" -A bcachefs-tools -I nixpkgs=channel:nixpkgs-unstable`
2. The tests fail to complete.

**Notify maintainers**
CC @davidak @chiiruno

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.33, NixOS, 20.09.git.1daea9b1a9e (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"config-tested, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: bcachefs-tools
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86252
