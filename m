From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wavpack: disabled asm for Darwin
Date: Mon, 14 Sep 2015 13:07:17 +0000
Message-ID: <9852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9852
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@codyopel
The current version of WavPack is not compatible with clang. This commit works around it by disabling asm and a small patch.
https://github.com/dbry/WavPack/issues/3

Tested on OX 10.10.5.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9852
base-commit: 54ced3be71424cd9d929826929551764b0b1fa2c
