From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add isGNU and isClang attributes to cc-wrapper
Date: Mon, 11 May 2015 21:47:40 +0000
Message-ID: <7817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7817
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are meant to replace the current idiom of using `stdenv.cc.cc.isGNU or false` to check which compiler we're currently building with.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7817
base-commit: ea0c877858e071d2258680cb4779786ff1f0dea0
