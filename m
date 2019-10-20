From: "StillerHarpo" <StillerHarpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python package box2d is not working for python 3
Date: Sun, 20 Oct 2019 10:32:39 +0000
Message-ID: <71435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71435
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When i try to install box2d i got the following error

`error: Box2D-2.3.2 not supported for interpreter python3.7`

**To Reproduce**
Steps to reproduce the behavior:
1. run `nix-shell -p python3Packages.box2d`

**Expected behavior**
box2d is installed

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.79, NixOS, 19.03.173592.e758436f986 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173592.e758436f986, nixos-unstable-19.09pre183832.20b993ef2c9"`
 - channels(florian): `"home-manager, nixos-19.03.173489.af5481e9b77, nixos-unstable-19.09pre192418.e19054ab3cd"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: python3.box2d
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71435
