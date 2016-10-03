From: "Alex Ivanov" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] rambox, franz: recommendations by Mic92
Date: Mon, 03 Oct 2016 13:41:37 +0000
Message-ID: <19197.patch.43d327c1376e@nixpkgs.nixlore.dev>
In-Reply-To: <19197@nixpkgs.nixlore.dev>
References: <19197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19197/commits/43d327c1376ebc7a53aff71595d11430f6899484
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                                             | 1 +
 .../networking/instant-messengers/franz/default.nix             | 2 ++
 .../networking/instant-messengers/rambox/default.nix            | 2 ++
 3 files changed, 5 insertions(+)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index cb8607cb199c..d94bc265bdd9 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -167,6 +167,7 @@
   giogadi = "Luis G. Torres <lgtorres42@gmail.com>";
   gleber = "Gleb Peregud <gleber.p@gmail.com>";
   globin = "Robin Gloster <mail@glob.in>";
+  gnidorah = "Alex Ivanov <yourbestfriend@opmbx.org>";
   goibhniu = "Cillian de Róiste <cillian.deroiste@gmail.com>";
   Gonzih = "Max Gonzih <gonzih@gmail.com>";
   gpyh = "Yacine Hmito <yacine.hmito@gmail.com>";
diff --git a/pkgs/applications/networking/instant-messengers/franz/default.nix b/pkgs/applications/networking/instant-messengers/franz/default.nix
index 71b5aaafaae6..1a69e530dd42 100644
--- a/pkgs/applications/networking/instant-messengers/franz/default.nix
+++ b/pkgs/applications/networking/instant-messengers/franz/default.nix
@@ -38,6 +38,8 @@ stdenv.mkDerivation rec {
     description = "A free messaging app that combines chat & messaging services into one application";
     homepage = http://meetfranz.com;
     license = licenses.free;
+    maintainers = [ stdenv.lib.maintainers.gnidorah ];
     platforms = ["x86_64-linux"];
+    hydraPlatforms = [];
   };
 }
diff --git a/pkgs/applications/networking/instant-messengers/rambox/default.nix b/pkgs/applications/networking/instant-messengers/rambox/default.nix
index f3aa363f3d51..028ec5249741 100644
--- a/pkgs/applications/networking/instant-messengers/rambox/default.nix
+++ b/pkgs/applications/networking/instant-messengers/rambox/default.nix
@@ -34,6 +34,8 @@ stdenv.mkDerivation rec {
     description = "Free and Open Source messaging and emailing app that combines common web applications into one";
     homepage = http://rambox.pro;
     license = licenses.mit;
+    maintainers = [ stdenv.lib.maintainers.gnidorah ];
     platforms = ["x86_64-linux"];
+    hydraPlatforms = [];
   };
 }
