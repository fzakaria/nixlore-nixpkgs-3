From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] IDEA Editor: Adds PHPStorm support
Date: Wed, 29 Oct 2014 01:43:36 +0000
Message-ID: <4712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4712
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change extends the IDEA package to support PHPStorm. This differs from the existing builds, as PHPStorm makes use of the Java port of Snappy, so no patching should be necessary.

This is my first attempt at writing a package in Nix, so I would appreciate all suggestions for how this could be improved.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4712
base-commit: 77afbf0bb9dae1ecf1307576eb59f240dcaa2f77
