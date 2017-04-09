From: "ThibaultRiviere" <ThibaultRiviere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Segfault using nmtui
Date: Sun, 09 Apr 2017 17:39:31 +0000
Message-ID: <24774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24774
X-GitHub-Login: ThibaultRiviere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Segfault using ```nmtui```
kernel: nmtui[4819]: segfault at 0 ip 00007f9cf6a7dc3a sp 00007ffdd40a4158 error 4 in libc-2.23.so[7f9cf69f1000+194000]

## Technical details

* System: (NixOS)
* Nix version: (nix-env (Nix) 1.11.8)
* Nixpkgs version: (17.09pre105258.01a8de97eb)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24774
