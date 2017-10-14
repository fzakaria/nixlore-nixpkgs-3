From: "Stefan Siegl" <stesie@brokenpipe.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] gn: 0.0.0.20170629 -> 0.0.0.20171013
Date: Sat, 14 Oct 2017 19:53:53 +0000
Message-ID: <30419.patch.c9020ed5d510@nixpkgs.nixlore.dev>
In-Reply-To: <30419@nixpkgs.nixlore.dev>
References: <30419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30419/commits/c9020ed5d51089b08590d2bc674f41259c4ea7c0
X-GitHub-Login: stesie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/gn/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/build-managers/gn/default.nix b/pkgs/development/tools/build-managers/gn/default.nix
index 5e7dd5214a04..389fb6719d1c 100644
--- a/pkgs/development/tools/build-managers/gn/default.nix
+++ b/pkgs/development/tools/build-managers/gn/default.nix
@@ -4,13 +4,13 @@ let
   depsGit = {
     "tools/gn" = fetchgit {
       url = "https://chromium.googlesource.com/chromium/src/tools/gn";
-      rev = "d0c518db129975ce88ff1de26c857873b0619c4b";
-      sha256 = "0l15vzmjyx6bwlz1qhn3fy7yx3qzzxr3drnkj3l0p0fmyxza52vx";
+      rev = "858366e6b3803ff067862a9b994776fc11124ba2";
+      sha256 = "0nylfi9jnp8f8i1vr7jxdskvjr7hi1g9hg7qxxqcy4bdrfr2npra";
     };
     "base" = fetchgit {
       url = "https://chromium.googlesource.com/chromium/src/base";
-      rev = "bc6e3ce8ca01b894751e1f7b22b561e3ae2e7f17";
-      sha256 = "1yl49v6nxbrfms52xf7fiwh7d4301m2aj744pa3hzzh989c5j6g5";
+      rev = "d56f52a20c2ca2ab28579677d2ea5483401bd47e";
+      sha256 = "0b29bmi3qfnvxwcljzbzi6im49nd7j6pf9zb5c53zb9pilwpsrqq";
     };
     "build" = fetchgit {
       url = "https://chromium.googlesource.com/chromium/src/build";
@@ -32,7 +32,7 @@ let
 in
   stdenv.mkDerivation rec {
     name = "gn";
-    version = "0.0.0.20170629";
+    version = "0.0.0.20171013";
     sourceRoot = ".";
 
     unpackPhase = ''
