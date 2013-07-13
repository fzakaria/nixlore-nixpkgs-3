From: "lovek323" <lovek323@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sdcv: fix build on darwin
Date: Sat, 13 Jul 2013 21:31:18 +0000
Message-ID: <744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/744
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add -lintl flag to NIX_CFLAGS_COMPILE

Fixes http://hydra.nixos.org/build/5516212

---
GitHub: https://github.com/NixOS/nixpkgs/pull/744
base-commit: e193a4f8987e2ffeb4c65fd39ede34082dd199df
