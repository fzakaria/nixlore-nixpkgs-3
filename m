From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos.tests.containers-imperative fails on master, blocking nixos-unstable channels
Date: Fri, 01 Jun 2018 14:32:53 +0000
Message-ID: <41361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41361
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`nixos.tests.containers-imperative` is failing on master, see [hydra logs](https://hydra.nixos.org/job/nixos/unstable-small/nixos.tests.containers-imperative.x86_64-linux/all). This is a blocker for the `nixos-unstable` and `nixos-unstable-small` channels. 

I am currently bisecting and analyzing the failure. Not yet sure whether it's the test or the containers that are broken.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41361
