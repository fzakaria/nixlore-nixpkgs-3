From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: notmuch: build broken with gnupg 2.2.6 (18.03)
Date: Wed, 18 Apr 2018 20:45:53 +0000
Message-ID: <39124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39124
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Recent bump of  `gnupg: 2.2.5 -> 2.2.6`  ~~~in  ecc5a2bc153148f7e554c45ca6d6e2d0582d1bb5 (master) and~~~ 31ed7ab (18.03)
broke the build of `notmuch`. 

It still compiles but a number of test cases fail - looks like `gnupg` output has changed. 

Upstream doesn't appear to have updated the tests yet so we will probably have to disable or patch them ourselves.

/cc maintainers @garbas @the-kenny @flokli @chaoflow

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39124
