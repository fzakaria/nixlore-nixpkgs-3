From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/kresd: never force `extraFeatures = false`
Date: Wed, 26 Feb 2020 14:16:34 +0000
Message-ID: <81122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81122
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #81109.  Regressed in PR #78392 (26858063).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/81122
base-commit: bee470ef9a8dc8af085e89135be94875552198f7
