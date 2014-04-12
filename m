From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] add thunderbird-bin: the binary package for Thunderbird mail client
Date: Sat, 12 Apr 2014 15:37:41 +0000
Message-ID: <2220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2220
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could not build Thunderbird 24.  This package installs the official binary with patchelf. If `config.i18n.defaultLocale` is defined, this package installs the appropriate binary for the locale.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2220
base-commit: 97982c4085bcf2a73d5933a93d30589aea045a36
