From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Re-implement ghcWithPackagesOld as a variant of ghcWithPackages that ignores collisions.
Date: Thu, 07 Nov 2013 11:27:29 +0000
Message-ID: <1188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1188
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change is intended to fix https://github.com/NixOS/nixpkgs/issues/1161
and to address some of the concerns that come up during the discussion of
https://github.com/NixOS/nixpkgs/commit/d64917ad17277b8e16893ee31533ec2e33446fa7.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1188
base-commit: 981c28735583f983ae25050fd1fc9533ae501aa0
