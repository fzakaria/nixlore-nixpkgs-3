From: "ashgillman" <ashgillman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ipython with Python 3.4 not building
Date: Fri, 10 Nov 2017 04:44:14 +0000
Message-ID: <31465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31465
X-GitHub-Login: ashgillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

ipython doesn't build on 3.4 as it can't find something called python_version

[stdout.txt](https://github.com/NixOS/nixpkgs/files/1460118/stdout.txt)

## Steps to reproduce

    nix-build --no-out-link -E 'with import <nixpkgs> {}; python34.withPackages (ps: with ps; [ipython])'

## Technical details

    System: Ubuntu 16.04
    Nix version: 1.11.5
    Nixpkgs version: 17.09: 2d1d381b81adab7f2bbf056f1591f6f7288262ae AND nixos-unstable:  2a894cd2d14e0858d4942cf3d15c188372c3a121

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31465
