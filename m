From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/19] Fix several haskellPackages build failures
Date: Sat, 07 Feb 2015 19:29:58 +0000
Message-ID: <6220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6220
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are updates to haskellPackages that address build failures only. I have successfully built all the updated packages, but I lack the resources to perform a complete rebuild of haskellPackages.

(I suppose haskellPackages is kind of obsolete by now, but it seems to make sense to keep it mostly building as long as its in-tree).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6220
base-commit: 50c8d1c495def4a527866a5cd4f19774e231e44c
