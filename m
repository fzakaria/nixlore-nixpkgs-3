From: "Alex Rice" <alexrice999@hotmail.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] Agda: Add turion as maintainer
Date: Sun, 29 Dec 2019 18:29:58 +0000
Message-ID: <76653.patch.8ee4c3698c57@nixpkgs.nixlore.dev>
In-Reply-To: <76653@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653/commits/8ee4c3698c573e76cdb6617356ef21a3013a18ae
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/agda/agda-categories/default.nix  | 2 +-
 pkgs/development/libraries/agda/agda-prelude/default.nix     | 2 +-
 pkgs/development/libraries/agda/iowa-stdlib/default.nix      | 2 +-
 pkgs/development/libraries/agda/standard-library/default.nix | 2 +-
 4 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/agda/agda-categories/default.nix b/pkgs/development/libraries/agda/agda-categories/default.nix
index 11f8d71f1cd7..9eb68b5a64ac 100644
--- a/pkgs/development/libraries/agda/agda-categories/default.nix
+++ b/pkgs/development/libraries/agda/agda-categories/default.nix
@@ -23,6 +23,6 @@ mkDerivation rec {
     hydraPlatforms = [];
     # Waiting for release 0.2 for this to work
     broken = true;
-    maintainers = with maintainers; [ alexarice ];
+    maintainers = with maintainers; [ alexarice turion ];
   };
 }
diff --git a/pkgs/development/libraries/agda/agda-prelude/default.nix b/pkgs/development/libraries/agda/agda-prelude/default.nix
index bdc1b27cef4f..2bec10c02dd1 100644
--- a/pkgs/development/libraries/agda/agda-prelude/default.nix
+++ b/pkgs/development/libraries/agda/agda-prelude/default.nix
@@ -27,6 +27,6 @@ mkDerivation rec {
     platforms = stdenv.lib.platforms.unix;
     # broken since Agda 2.6.1
     broken = true;
-    maintainers = with maintainers; [ mudri alexarice ];
+    maintainers = with maintainers; [ mudri alexarice turion ];
   };
 }
diff --git a/pkgs/development/libraries/agda/iowa-stdlib/default.nix b/pkgs/development/libraries/agda/iowa-stdlib/default.nix
index 3cd1921be2d5..55cd6a742e54 100644
--- a/pkgs/development/libraries/agda/iowa-stdlib/default.nix
+++ b/pkgs/development/libraries/agda/iowa-stdlib/default.nix
@@ -26,6 +26,6 @@ mkDerivation (rec {
     platforms = stdenv.lib.platforms.unix;
     # broken since Agda 2.6.1
     broken = true;
-    maintainers = with stdenv.lib.maintainers; [ alexarice ];
+    maintainers = with stdenv.lib.maintainers; [ alexarice turion ];
   };
 })
diff --git a/pkgs/development/libraries/agda/standard-library/default.nix b/pkgs/development/libraries/agda/standard-library/default.nix
index 1b76aefe6fc1..4bff585ac3a9 100644
--- a/pkgs/development/libraries/agda/standard-library/default.nix
+++ b/pkgs/development/libraries/agda/standard-library/default.nix
@@ -21,6 +21,6 @@ mkDerivation rec {
     description = "A standard library for use with the Agda compiler";
     license = stdenv.lib.licenses.mit;
     platforms = stdenv.lib.platforms.unix;
-    maintainers = with maintainers; [ jwiegley mudri alexarice ];
+    maintainers = with maintainers; [ jwiegley mudri alexarice turion ];
   };
 }
