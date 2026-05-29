From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] screen: 5.0.3 -> 5.0.4
Date: Fri, 29 May 2026 05:29:02 +0000
Message-ID: <525430.patch.cce831746360@nixpkgs.nixlore.dev>
In-Reply-To: <525430@nixpkgs.nixlore.dev>
References: <525430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525430/commits/cce831746360a2e457be808386ce52d99c54f632
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/screen/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/screen/package.nix b/pkgs/by-name/sc/screen/package.nix
index 490e7c798a5b..2a0e4f4d8f03 100644
--- a/pkgs/by-name/sc/screen/package.nix
+++ b/pkgs/by-name/sc/screen/package.nix
@@ -12,11 +12,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "screen";
-  version = "5.0.3";
+  version = "5.0.4";
 
   src = fetchurl {
     url = "mirror://gnu/screen/screen-${finalAttrs.version}.tar.gz";
-    hash = "sha256-lByY/+zcpL/0u9HNbwj70YlnNTr/xGUhBAqZna+9OaI=";
+    hash = "sha256-ir1GXyDn9eDrUGVXv9uPnepBFmejRAOq0gtjkccYqiE=";
   };
 
   configureFlags = [
