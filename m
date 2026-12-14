From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mastodon: 4.6.13 -> 4.6.15
Date: Mon, 14 Dec 2026 15:07:01 +0000
Message-ID: <602354.patch.cbc5bf4a65b7@nixpkgs.nixlore.dev>
In-Reply-To: <602354@nixpkgs.nixlore.dev>
References: <602354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602354/commits/cbc5bf4a65b79e48b2f24bd9b3751ead8dc4aa05
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://github.com/mastodon/mastodon/releases/tag/v4.6.14
https://github.com/mastodon/mastodon/releases/tag/v4.6.15

f mastodon
---
 pkgs/by-name/ma/mastodon/gemset.nix | 49 ++++++++++++++---------------
 pkgs/by-name/ma/mastodon/source.nix |  4 +--
 2 files changed, 26 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/ma/mastodon/gemset.nix b/pkgs/by-name/ma/mastodon/gemset.nix
index 0b0f27efe558..77518e264b9a 100644
--- a/pkgs/by-name/ma/mastodon/gemset.nix
+++ b/pkgs/by-name/ma/mastodon/gemset.nix
@@ -259,10 +259,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0456x4wxahdscbld1z2lqr6kamdf06agnhfffl7261zfsvkwf5wi";
+      sha256 = "0qnyv445xndwiks86azzq22pih1b3nlx5q6nbbb1vw5d070bj4sy";
       type = "gem";
     };
-    version = "2.9.2";
+    version = "2.10.0";
   };
   aes_key_wrap = {
     groups = [ "default" ];
@@ -637,10 +637,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0b65lw8a5s0x7g6c4h0mfzhqn83nwaql2m2hwqii321clvvh8lfz";
+      sha256 = "1kcqbgxqyb9bidf8ygfcw0f75knqli9sm4f9mavmcfcqis6rvc78";
       type = "gem";
     };
-    version = "0.5.10.2";
+    version = "0.6.2.2";
   };
   cgi = {
     groups = [ "default" ];
@@ -772,10 +772,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1rbdzl9n8ppyp38y75hw06s17kp922ybj6jfvhz52p83dg6xpm6m";
+      sha256 = "0higp0ncrbjskq5qbxq1wnidc6i8ifrr3nsfn2ad38mm3b1nd39c";
       type = "gem";
     };
-    version = "1.3.1";
+    version = "1.4.0";
   };
   crack = {
     dependencies = [
@@ -805,10 +805,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1zjfw8xs3zlqaa07s4m500x84i6437l9r9mk4dwqx7y5lb3la0bs";
+      sha256 = "0p11m8dwdw5vckkw1gkx7rfh3lf0hgkxs25gyfml4b8bdcjd8fax";
       type = "gem";
     };
-    version = "1.0.8";
+    version = "1.0.9";
   };
   css_parser = {
     dependencies = [
@@ -890,10 +890,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1djjx5332d1hdh9s782dyr0f9d4fr9rllzdcz2k0f8lz2730l2rf";
+      sha256 = "155q07qbrzxxiwa8wdzz25iifqynxdpylzq850mz188i327ln4lg";
       type = "gem";
     };
-    version = "1.11.1";
+    version = "1.11.2";
   };
   debug_inspector = {
     groups = [
@@ -1147,15 +1147,14 @@
     version = "1.4.0";
   };
   excon = {
-    dependencies = [ "logger" ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "14qwz5qsrnzcf1xkc05gkjjbih1g19lx82l0vnavya7zkd8i9m2n";
+      sha256 = "1dv8gvpvmn2cyhjx6bbhksf5k2d3dwf7lrqd55r9cra3a1v9j39g";
       type = "gem";
     };
-    version = "1.8.0";
+    version = "1.13.0";
   };
   fabrication = {
     groups = [
@@ -3235,10 +3234,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1isfvhl6r55ddxwq8qsmn6zbljfmzjgq5zszjhm7mg1y8rgciv0z";
+      sha256 = "1k0d8vpg160wjnp344wyn3jp70c8paz3nhglrzninihciz8c2dc2";
       type = "gem";
     };
-    version = "3.2.8";
+    version = "3.2.9";
   };
   rack-attack = {
     dependencies = [ "rack" ];
@@ -3293,10 +3292,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1b4bamcbpk29i7jvly3i7ayfj69yc1g03gm4s7jgamccvx12hvng";
+      sha256 = "16as0s0hg7a7mhrcv4dpavawxwdiidbcwlj4ai0l0b26mr6pcx8f";
       type = "gem";
     };
-    version = "4.2.1";
+    version = "4.2.2";
   };
   rack-proxy = {
     dependencies = [ "rack" ];
@@ -4094,10 +4093,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "15vvlwryigvzndh24r8ac2yr837pw1gfz2nd9kd45vk97z54mhc4";
+      sha256 = "0mnq6m3ywr592b4dblks8k6wxg395lygfnirxg8zizxjzjbg5bhz";
       type = "gem";
     };
-    version = "7.0.2";
+    version = "7.0.4";
   };
   scenic = {
     dependencies = [
@@ -4775,10 +4774,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1z710ndfr9yajywhji8mr5gc3j3wnr0alq754q15nh7k73wgbrlv";
+      sha256 = "19jx764nc5k8c1h0f1krgr5119vfqfpqa3af7iwapjkqi5q0953c";
       type = "gem";
     };
-    version = "3.4.3";
+    version = "3.4.5";
   };
   webfinger = {
     dependencies = [
@@ -4845,10 +4844,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0ij19k6034x0c4hw0ywa7wnk5s912r8aq0hhjss10d5z36q5dicp";
+      sha256 = "0xpm74rr517v5j7h3gs0qp9yh6i8yqjgg3pcibjfqivkk3ybf2g2";
       type = "gem";
     };
-    version = "0.8.2";
+    version = "0.9.2";
   };
   websocket-extensions = {
     groups = [
@@ -4858,10 +4857,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0hc2g9qps8lmhibl5baa91b4qx8wqw872rgwagml78ydj8qacsqw";
+      sha256 = "0lh79xskkg4bhi4mmlw154darg8am7k9wzp6cjsr90i1g6ysm4hl";
       type = "gem";
     };
-    version = "0.1.5";
+    version = "0.3.0";
   };
   wisper = {
     groups = [ "default" ];
diff --git a/pkgs/by-name/ma/mastodon/source.nix b/pkgs/by-name/ma/mastodon/source.nix
index f7c658bf546f..e0e51db67666 100644
--- a/pkgs/by-name/ma/mastodon/source.nix
+++ b/pkgs/by-name/ma/mastodon/source.nix
@@ -5,14 +5,14 @@
   patches ? [ ],
 }:
 let
-  version = "4.6.13";
+  version = "4.6.15";
 in
 applyPatches {
   src = fetchFromGitHub {
     owner = "mastodon";
     repo = "mastodon";
     rev = "v${version}";
-    hash = "sha256-+Etrqt1GehrHiaULj3EjcXm4jaqSIc0pv/qh20W8Dt4=";
+    hash = "sha256-Z/HKcO7Up9c/3Cw1ljTTYbTksUyrZ8scbut0KbIl7uU=";
     passthru = {
       inherit version;
       yarnHash = "sha256-VlOG91ZuO+1UXTbtwIrYUbqHjmSfPSfLhrf4TxCJqJ0=";
