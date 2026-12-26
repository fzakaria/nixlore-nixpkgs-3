From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dawarich: 1.26.1 -> 1.26.6
Date: Sat, 26 Dec 2026 15:39:47 +0000
Message-ID: <607678.patch.b528afc23bd1@nixpkgs.nixlore.dev>
In-Reply-To: <607678@nixpkgs.nixlore.dev>
References: <607678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607678/commits/b528afc23bd1d2ac2a729b089dd08e771aef2ea3
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Freika/dawarich/releases/tag/1.26.2
https://github.com/Freika/dawarich/releases/tag/1.26.3
https://github.com/Freika/dawarich/releases/tag/1.26.4
https://github.com/Freika/dawarich/releases/tag/1.26.5
https://github.com/Freika/dawarich/releases/tag/1.26.6
---
 pkgs/by-name/da/dawarich/gemset.nix   | 16 ++++++++--------
 pkgs/by-name/da/dawarich/sources.json |  4 ++--
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/da/dawarich/gemset.nix b/pkgs/by-name/da/dawarich/gemset.nix
index a0bda24d449d..3fdee5ff0d3a 100644
--- a/pkgs/by-name/da/dawarich/gemset.nix
+++ b/pkgs/by-name/da/dawarich/gemset.nix
@@ -485,10 +485,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0pj040wjzqzrjhd4kjabfkfq8mvdw81s8vc9ngw2m0r0xinf8v7k";
+      sha256 = "0xj6rqdp1agjyrdxcs5y5jmdvaq9jgna4d8h8zlhlgzcgjqakf7d";
       type = "gem";
     };
-    version = "1.27.0";
+    version = "1.27.1";
   };
   brakeman = {
     dependencies = [ "racc" ];
@@ -2587,10 +2587,10 @@
     ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "02pn63i2r5z44hcfhxbaag9rvqsyznsliivnn7f3dzaw1a43gz5y";
+      sha256 = "036pcz6bcbwy40yzgsj2xqwn0mqkjvxfj7cyv8pypmf8psjmkpf5";
       type = "gem";
     };
-    version = "8.1.0";
+    version = "8.2.0";
   };
   redis = {
     groups = [
@@ -3022,10 +3022,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "17jyr03d0j1vy15dfp6bg048g05w85pywanz1q62jal2k3va0fj8";
+      sha256 = "145z75bdm4qnb4vp21gyr3kpdcl8vjgnz6xhamxf6jk0yk87s275";
       type = "gem";
     };
-    version = "3.7.1";
+    version = "3.9.0";
   };
   sanitize = {
     dependencies = [
@@ -3160,10 +3160,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "118fdpg7h1ny1fz6kmiyz6gccvwmb23h6bhsi1hdpf7ib4byq8ia";
+      sha256 = "09x4lf0sz1f6mpdj40dr631bp472n9c51xl4rh5mhss25m050ix2";
       type = "gem";
     };
-    version = "1.3.2";
+    version = "1.3.3";
   };
   simpleidn = {
     groups = [ "default" ];
diff --git a/pkgs/by-name/da/dawarich/sources.json b/pkgs/by-name/da/dawarich/sources.json
index 7d47379f1299..ea3029658a84 100644
--- a/pkgs/by-name/da/dawarich/sources.json
+++ b/pkgs/by-name/da/dawarich/sources.json
@@ -1,5 +1,5 @@
 {
-  "version": "1.26.1",
-  "hash": "sha256-z+06buLHqG0/7B6gooFLX3uv8SsJZ0EuZzsWST72Ha8=",
+  "version": "1.26.6",
+  "hash": "sha256-FF3taDaOHwCie0K9UAXjdR2NIdVOD8RuhXtugJIgmNY=",
   "npmHash": "sha256-byxGNsn7cQbQ84vTy2wMMjsW4WBQOpowkfuLsTEZKmM="
 }
