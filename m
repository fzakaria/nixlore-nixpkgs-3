From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] river-channel: 0.5.2 -> 0.5.3
Date: Sun, 20 Dec 2026 12:03:35 +0000
Message-ID: <605046.patch.790337f72b78@nixpkgs.nixlore.dev>
In-Reply-To: <605046@nixpkgs.nixlore.dev>
References: <605046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605046/commits/790337f72b78c71d527227adc9719f458c5a7560
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/river-channel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ri/river-channel/package.nix b/pkgs/by-name/ri/river-channel/package.nix
index 18523e56ca31..1ab4022c3f2c 100644
--- a/pkgs/by-name/ri/river-channel/package.nix
+++ b/pkgs/by-name/ri/river-channel/package.nix
@@ -17,7 +17,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "river-channel";
-  version = "0.5.2";
+  version = "0.5.3";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "Sivecano";
     repo = "channel";
     tag = finalAttrs.version;
-    hash = "sha256-4OhtFcveAYuolOedTWetDDHffaFPmLsPieBWyUE5nvw=";
+    hash = "sha256-DlfzMGysfn+5tkA9Cj3UqkAYbkeV5/oL7MgAo4kcYsk=";
   };
 
   nativeBuildInputs = [
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   zigDeps = zig.fetchDeps {
     inherit (finalAttrs) src pname version;
-    hash = "sha256-bKADg3LwI3ehAyIGRX6vw9dutOXXmrDQ0NkDotI6eZw=";
+    hash = "sha256-RCnXEJnnHgMf4GH6L+1DCBW8c/KBNuAnosgvkkhkSHk=";
   };
 
   postConfigure = ''
