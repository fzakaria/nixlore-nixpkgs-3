From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] highscore-prosystem: 0-unstable-2026-10-09 -> 0-unstable-2026-12-16
Date: Wed, 30 Dec 2026 13:54:47 +0000
Message-ID: <609440.patch.0abd115ae3aa@nixpkgs.nixlore.dev>
In-Reply-To: <609440@nixpkgs.nixlore.dev>
References: <609440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609440/commits/0abd115ae3aae24dfef5494112ddcda52961eef6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/highscore-prosystem/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hi/highscore-prosystem/package.nix b/pkgs/by-name/hi/highscore-prosystem/package.nix
index 5bb2240b51a8..9d45e815c66a 100644
--- a/pkgs/by-name/hi/highscore-prosystem/package.nix
+++ b/pkgs/by-name/hi/highscore-prosystem/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "highscore-prosystem";
-  version = "0-unstable-2026-10-09";
+  version = "0-unstable-2026-12-16";
 
   src = fetchFromGitLab {
     owner = "highscore-emu";
     repo = "prosystem";
-    rev = "4eacaf79a9e29bc58fcfd32cc4869248f2a0a4b6";
-    hash = "sha256-1Hf7WSapRy6v097/sq5SmTnJZC++6NDnBxxMa77ODq4=";
+    rev = "ce5cd736b0c60037b9b34c0483bd2ef3bdf8c690";
+    hash = "sha256-m66B7aTCV9td0QlHAaAZoRTMaUSaM39H3szu3tajezY=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/highscore";
