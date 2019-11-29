From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python2.7-python-otr-1.2.0: Test failure: ImportError: No module named zope.interface
Date: Fri, 29 Nov 2019 11:22:53 +0000
Message-ID: <74619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74619
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Cannot build python-otr because of a failing test. I suspect that the cause is an undeclared dependency (but didn't check it yet).

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-build -I nixpkgs=. -A pythonPackages.python-otr` on 724133984f066ee7ad1592f08ae886a718eb31c6

**Expected behavior**
Build output in `result`

**Additional context**
See attached log output: [python-otr.log](https://github.com/NixOS/nixpkgs/files/3904931/python-otr.log)

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-65-generic, Ubuntu, 18.04.3 LTS (Bionic Beaver)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(ck): `"nixos-15.09-15.09.1262.3727911, nixos-16.09-16.09.1943.25f4906da6, nixos-17.09-17.09.3269.14f9ee66e63, nixos-18.09-18.09.2574.a7e559a5504"`
 - channels(root): `"nixpkgs-19.09.1279.5f506b95f9f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/74619
