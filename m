From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Skarnet software: Rename attributes & split outputs
Date: Sun, 22 Jul 2018 19:49:40 +0000
Message-ID: <43980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43980
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This (rather large) PR adds multiple outputs to all skarnet.org software. It also renames the attribute names of muilti-word packages to be more consistent.

In the future it might make sense to write a `buildSkarnetPackage` function to remove the duplication between most package derivations.

cc maintainer @pmahoney

---
GitHub: https://github.com/NixOS/nixpkgs/pull/43980
base-commit: f03238525cec2e4589b0d748a19df94342f83bb1
