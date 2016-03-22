From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] expose bootstrapped-pip in pythonPackages
Date: Tue, 22 Mar 2016 19:39:05 +0000
Message-ID: <14123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14123
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was using this as a workaround before:
```
nix-instantiate -E 'with import <nixpkgs> {}; callPackage <nixpkgs/pkgs/development/python-modules/bootstrapped-pip> {}'
```
- Built on platform(s)
  - [ ] NixOS
  - [x] OS X
  - [x] Linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14123
base-commit: b6aa08878d9766804c07ff586fa7bfd1dc433e95
