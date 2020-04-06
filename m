From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package vagrant broken: camlp4 is not available for OCaml 4.09.1
Date: Mon, 06 Apr 2020 01:56:02 +0000
Message-ID: <84416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84416
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
```
in job ‘vagrant.x86_64-linux’:
camlp4 is not available for OCaml 4.09.1
```

**To Reproduce**
Steps to reproduce the behavior:
1. Build vagrant on latest master
2. Get error

**Expected behavior**
Builds

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-72-generic, Ubuntu, 18.04.4 LTS (Bionic Beaver)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(maciej): `"nixos-20.09pre218613.ae6bdcc5358, nixpkgs-20.09pre218717.05f0934825c"`
 - nixpkgs: `/home/maciej/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
 - vagrant
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84416
