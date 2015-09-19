From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nodejs: 0.12.7 -> 4.1.0
Date: Sat, 19 Sep 2015 13:45:21 +0000
Message-ID: <9941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9941
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A big version jump after io.js merge.

`dontDisableStatic` flag is added since the `./configure` script didn't
recognize `--disable-static` flag added by default.

New dependencies are also introduced, coming from io.js.

I tested this using a fairly large nodejs project, and the basic functionality was working; probably some packages are broken but most of them will work, I hope.

cc @cillianderoiste @Havvy

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9941
base-commit: 1f5f472a8a21f9bceed7f50c581007cb9c7ec3d6
