From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ghc: support building with integer-simple
Date: Wed, 25 Jan 2017 00:21:15 +0000
Message-ID: <22121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22121
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the flag `enableIntegerSimple` is true GHC will be build with the GPL-free but slower `integer-simple` library instead of the faster but GPLed `integer-gmp` library.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22121
base-commit: 5e7221e65b52a0ad9d3b7c03efd2e374ee109ce1
