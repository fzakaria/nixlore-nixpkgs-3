From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "Don't fail if env-vars cannot be written to"
Date: Wed, 04 Nov 2015 06:30:30 +0000
Message-ID: <10817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10817
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#10262

This is a stdenv rebuild; don't merge such to master directly, please.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10817
base-commit: baba136c30ad8fbc698c5194c14c5e028b17bdb5
