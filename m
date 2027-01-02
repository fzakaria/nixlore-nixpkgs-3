From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] river-channel: 0.5.3 -> 0.6.0
Date: Sat, 02 Jan 2027 00:37:11 +0000
Message-ID: <610374.patch.c961e0bc46f0@nixpkgs.nixlore.dev>
In-Reply-To: <610374@nixpkgs.nixlore.dev>
References: <610374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610374/commits/c961e0bc46f0a194db4c98a9dcdbcb80d525b4d7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/river-channel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ri/river-channel/package.nix b/pkgs/by-name/ri/river-channel/package.nix
index 1ab4022c3f2c..9f362b51e04b 100644
--- a/pkgs/by-name/ri/river-channel/package.nix
+++ b/pkgs/by-name/ri/river-channel/package.nix
@@ -17,7 +17,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "river-channel";
-  version = "0.5.3";
+  version = "0.6.0";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "Sivecano";
     repo = "channel";
     tag = finalAttrs.version;
-    hash = "sha256-DlfzMGysfn+5tkA9Cj3UqkAYbkeV5/oL7MgAo4kcYsk=";
+    hash = "sha256-OC9nW54bCIBM2v71+za3L+h/s5y4MIlJkLf5eAut4AM=";
   };
 
   nativeBuildInputs = [
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   zigDeps = zig.fetchDeps {
     inherit (finalAttrs) src pname version;
-    hash = "sha256-RCnXEJnnHgMf4GH6L+1DCBW8c/KBNuAnosgvkkhkSHk=";
+    hash = "sha256-bjqZHirqRVHoYNq9T2seEw+UEInZdbnr/Tb+K6rnhR4=";
   };
 
   postConfigure = ''
