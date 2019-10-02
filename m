From: "Luke Clifton" <luke-clifton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/development/haskell-modules/configuration-common.nix
Date: Wed, 02 Oct 2019 04:42:29 +0000
Message-ID: <70222.patch.cb0b425ab3c3@nixpkgs.nixlore.dev>
In-Reply-To: <70222@nixpkgs.nixlore.dev>
References: <70222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70222/commits/cb0b425ab3c34adf32a15f83bd5076771dc9e46f
X-GitHub-Login: luke-clifton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Dennis Gosnell <cdep.illabout@gmail.com>
---
 pkgs/development/haskell-modules/configuration-common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index e9f53a992e78..8f9527309f3c 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -147,7 +147,7 @@ self: super: {
 
   barbly = if pkgs.stdenv.isDarwin
     then addBuildDepend super.barbly pkgs.darwin.apple_sdk.frameworks.AppKit
-    else super.halive;
+    else super.barbly;
 
   # Hakyll's tests are broken on Darwin (3 failures); and they require util-linux
   hakyll = if pkgs.stdenv.isDarwin
