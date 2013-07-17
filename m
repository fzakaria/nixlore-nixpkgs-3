From: "errge" <errge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Use fetchgit for vanitygen instead of fetchurl, github changed something
Date: Wed, 17 Jul 2013 10:18:55 +0000
Message-ID: <765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/765
X-GitHub-Login: errge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Github changed something and the sha256 of the tar.gz for the same tag changed. :(

Probably it's better to only depend on git, so I changed the nix expression with fetchgit.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/765
base-commit: 329a70500595e17729931781f411ec8a9964ee3d
