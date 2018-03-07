From: "Adam Copp" <adamcopp@adamcopp4.lon.corp.google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Fix maintainer list
Date: Wed, 07 Mar 2018 11:11:59 +0000
Message-ID: <36413.patch.2040e4c2f873@nixpkgs.nixlore.dev>
In-Reply-To: <36413@nixpkgs.nixlore.dev>
References: <36413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36413/commits/2040e4c2f8733b30888dc7a2bd2abff40d55bc23
X-GitHub-Login: Esteth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                    | 4 ++++
 pkgs/development/libraries/vo-amrwbenc/default.nix | 2 +-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 134ec56788e8..41e09ec09f69 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -63,6 +63,10 @@
     github = "DmitryTsygankov";
     name = "Dmitry Tsygankov";
   };
+  Esteth = {
+    email = "adam.copp@gmail.com";
+    name = "Adam Copp";
+  };
   FireyFly = {
     email = "nix@firefly.nu";
     github = "FireyFly";
diff --git a/pkgs/development/libraries/vo-amrwbenc/default.nix b/pkgs/development/libraries/vo-amrwbenc/default.nix
index 7a6089722c0f..70c5b5bda3e8 100644
--- a/pkgs/development/libraries/vo-amrwbenc/default.nix
+++ b/pkgs/development/libraries/vo-amrwbenc/default.nix
@@ -16,6 +16,6 @@ stdenv.mkDerivation {
     homepage = "http://sourceforge.net/projects/opencore-amr/";
     description = "VisualOn Adaptive Multi Rate Wideband (AMR-WB) encoder";
     license = "stdenv.lib.licenses.apache";
-    maintainers = [ stdenv.lib.maintainers.esteth ];
+    maintainers = [ stdenv.lib.maintainers.Esteth ];
   };
 }
