From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] forgejo-lts: 15.0.14 -> 15.0.15
Date: Wed, 23 Dec 2026 22:47:06 +0000
Message-ID: <606680.patch.f3295b1c5ba5@nixpkgs.nixlore.dev>
In-Reply-To: <606680@nixpkgs.nixlore.dev>
References: <606680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606680/commits/f3295b1c5ba5aacea0c49a584fc12a9a7730289b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://codeberg.org/forgejo/forgejo/src/branch/forgejo/release-notes-published/15.0.15.md

(cherry picked from commit 98db345aeb066852c221d2d4a4e10fdaac5794dc)
---
 pkgs/by-name/fo/forgejo/lts.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fo/forgejo/lts.nix b/pkgs/by-name/fo/forgejo/lts.nix
index cff30adcdd58..9266bae6483f 100644
--- a/pkgs/by-name/fo/forgejo/lts.nix
+++ b/pkgs/by-name/fo/forgejo/lts.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
-  version = "15.0.14";
-  hash = "sha256-uq7YQgALk6fMHlUDiMralq/fpfryRhxO+dsyMMslEfs=";
+  version = "15.0.15";
+  hash = "sha256-LqIFpIjHil5qrglDiIVwnsMCBkNTNU0CqlMtY3GXFWM=";
   npmDepsHash = "sha256-WEEIcmv844ekkBvoEgKqEtbo310H151nWzzsuu1XT/Q=";
   vendorHash = "sha256-gJjun9mobdxFGSutuDD9sPPvtIG3OiAmCkltMC2QPWY=";
   lts = true;
