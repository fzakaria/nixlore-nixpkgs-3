From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansel: 0-unstable-2026-12-12 -> 0-unstable-2026-12-21
Date: Tue, 22 Dec 2026 23:53:54 +0000
Message-ID: <606209.patch.122634cf1541@nixpkgs.nixlore.dev>
In-Reply-To: <606209@nixpkgs.nixlore.dev>
References: <606209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606209/commits/122634cf1541b53f5e596ca853d8b4fb31775724
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ansel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/ansel/package.nix b/pkgs/by-name/an/ansel/package.nix
index 471a6ec18a04..da0b69dcefb3 100644
--- a/pkgs/by-name/an/ansel/package.nix
+++ b/pkgs/by-name/an/ansel/package.nix
@@ -64,13 +64,13 @@
 }:
 stdenv.mkDerivation {
   pname = "ansel";
-  version = "0-unstable-2026-12-12";
+  version = "0-unstable-2026-12-21";
 
   src = fetchFromGitHub {
     owner = "aurelienpierreeng";
     repo = "ansel";
-    rev = "5113329b2425893764906e4680579de83d89bb37";
-    hash = "sha256-1WZ3QLvoWW+X4Jk4Q9Ru0aWjr2nSO+yPHaL45r9+G7A=";
+    rev = "997bf279238882a8d1dd7eb19459f7978fbf3e4f";
+    hash = "sha256-+2E7YXVUbBN8X2XgJ7DuU5qGMsFqPSr3Ls93Eb260qU=";
     fetchSubmodules = true;
   };
 
