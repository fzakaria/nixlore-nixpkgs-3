From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove zalakain
Date: Mon, 14 Dec 2026 22:31:59 +0000
Message-ID: <602522.patch.cc9c4e2f93bd@nixpkgs.nixlore.dev>
In-Reply-To: <602522@nixpkgs.nixlore.dev>
References: <602522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602522/commits/cc9c4e2f93bd032a6c53a5dd0d944bdf09e21744
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not an org member, and apparently inactive.

(cherry picked from commit 0d72355d75a5896d1ee8d5c4a93e0aea907ff4f5)
---
 maintainers/maintainer-list.nix           | 6 ------
 pkgs/by-name/hu/hunspell/dictionaries.nix | 2 +-
 pkgs/by-name/jr/jrnl/package.nix          | 4 +---
 pkgs/by-name/me/metar/package.nix         | 2 +-
 pkgs/by-name/xo/xonotic/package.nix       | 4 +---
 5 files changed, 4 insertions(+), 14 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0f1745c38799..94f214914356 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -33312,12 +33312,6 @@
     githubId = 6191421;
     name = "Edward d'Albon";
   };
-  zalakain = {
-    email = "ping@umazalakain.info";
-    github = "umazalakain";
-    githubId = 1319905;
-    name = "Uma Zalakain";
-  };
   zaldnoay = {
     email = "zunway@outlook.com";
     github = "zaldnoay";
diff --git a/pkgs/by-name/hu/hunspell/dictionaries.nix b/pkgs/by-name/hu/hunspell/dictionaries.nix
index 43f847289b72..953d38042127 100644
--- a/pkgs/by-name/hu/hunspell/dictionaries.nix
+++ b/pkgs/by-name/hu/hunspell/dictionaries.nix
@@ -293,7 +293,7 @@ let
         description = shortDescription;
         longDescription = longDescription;
         license = lib.licenses.gpl2;
-        maintainers = with lib.maintainers; [ zalakain ];
+        maintainers = [ ];
         platforms = lib.platforms.all;
       };
     };
diff --git a/pkgs/by-name/jr/jrnl/package.nix b/pkgs/by-name/jr/jrnl/package.nix
index b03c4ddc62a9..03cbb92be203 100644
--- a/pkgs/by-name/jr/jrnl/package.nix
+++ b/pkgs/by-name/jr/jrnl/package.nix
@@ -68,9 +68,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     homepage = "https://jrnl.sh/";
     changelog = "https://github.com/jrnl-org/jrnl/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [
-      zalakain
-    ];
+    maintainers = [ ];
     mainProgram = "jrnl";
   };
 })
diff --git a/pkgs/by-name/me/metar/package.nix b/pkgs/by-name/me/metar/package.nix
index da4902475359..033e3c33e7a5 100644
--- a/pkgs/by-name/me/metar/package.nix
+++ b/pkgs/by-name/me/metar/package.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation {
       Cumulunimbus is not yet decoded.
     '';
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ zalakain ];
+    maintainers = [ ];
     mainProgram = "metar";
   };
 }
diff --git a/pkgs/by-name/xo/xonotic/package.nix b/pkgs/by-name/xo/xonotic/package.nix
index 07329261ebb8..a78015c9f3df 100644
--- a/pkgs/by-name/xo/xonotic/package.nix
+++ b/pkgs/by-name/xo/xonotic/package.nix
@@ -61,9 +61,7 @@ let
     '';
     homepage = "https://www.xonotic.org/";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [
-      zalakain
-    ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 
