From: "errge" <errge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Enable parallel building for cloog and isl
Date: Thu, 28 Aug 2014 16:42:38 +0000
Message-ID: <3832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3832
X-GitHub-Login: errge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since these are GCC dependencies, this speeds up building the
stdenv closure.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3832
base-commit: 1f2b636ff62ed6df735c6ee187f495c6371d9283
