From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] stdenv: Add isPc helper to replace (isi686 || isx86_64)
Date: Thu, 14 May 2015 21:04:13 +0000
Message-ID: <7846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7846
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a relatively common operation to compare the current platform to PC platforms, i.e. x86 compatible platforms.

Bikeshedding: maybe there's a better name than `isPc`?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7846
base-commit: 5b7837c0d37622b6ad1888c669039c7dfd5c6229
