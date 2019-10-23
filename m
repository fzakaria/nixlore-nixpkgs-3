From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgs.i686Linux.openssl_1_0_2 does not build
Date: Wed, 23 Oct 2019 08:53:57 +0000
Message-ID: <71786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71786
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The Linux i686 version of openssl does not build on the `staging-next` branch.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-build -A pkgsi686Linux.openssl_1_0_2`

Caused by 703e44675c5e62b0dbbd37b76153383fc0b5ee47, https://github.com/NixOS/nixpkgs/pull/71457 cc @dingxiangfei2009 

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:  `pkgsi686Linux.openssl_1_0_2`
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71786
