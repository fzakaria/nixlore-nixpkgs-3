From: "edofic" <edofic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: phantomjs2 does not build on darwin
Date: Thu, 26 Jan 2017 10:53:04 +0000
Message-ID: <22172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22172
X-GitHub-Login: edofic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Build fails because it depends on `cups`. But darwin support for `cups` [was removed here](https://github.com/NixOS/nixpkgs/commit/5d6da38d33)

### Steps to reproduce

`nix-shell -p phantomjs2` on a darwin machine.

## Technical details

* System: macOS Sierra
* Nix version: 1.11.5
* Nixpkgs version: 17.03pre98682.f673243


cc @NejcZupec

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22172
