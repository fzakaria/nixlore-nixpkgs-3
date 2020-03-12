From: "eoli3n" <eoli3n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Variety is not working
Date: Thu, 12 Mar 2020 08:29:54 +0000
Message-ID: <82387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82387
X-GitHub-Login: eoli3n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When running variety with sway, errors prompt
Use ``variety --next`` doesn't work.

**To Reproduce**
Steps to reproduce the behavior:
1. install variety ``nix-env -iA nixos.variety``
2. Run it ``variety``

**Expected behavior**
No errors and "next" and "previous" functions working.

**Additional context**
http://ix.io/2e1o

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.17, NixOS, 20.09pre215947.82b54d49066 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-20.09pre215947.82b54d49066"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: variety
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82387
