From: "vizanto" <vizanto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix "nix" stdenv
Date: Sun, 28 Feb 2016 17:39:02 +0000
Message-ID: <13554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13554
X-GitHub-Login: vizanto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds the missing `gnugrep`, causing "assertion failed" for all platforms using "nix" stdenv.

Broken by changes introduced in d96893647de5c519c458c1254f043f2d67d9b29c

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13554
base-commit: a9d24cedeb3ba97a4e23ff93fadff32280ff0ab6
