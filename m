From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] memorymapping: fix version
Date: Sat, 26 Dec 2026 20:31:56 +0000
Message-ID: <607759.patch.ccc415a49252@nixpkgs.nixlore.dev>
In-Reply-To: <607759@nixpkgs.nixlore.dev>
References: <607759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607759/commits/ccc415a49252919446385bde5c0b51883a638677
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/memorymapping/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/memorymapping/default.nix b/pkgs/development/libraries/memorymapping/default.nix
index 03b92919cdda..d8cbf1481b9d 100644
--- a/pkgs/development/libraries/memorymapping/default.nix
+++ b/pkgs/development/libraries/memorymapping/default.nix
@@ -6,7 +6,7 @@
 
 stdenv.mkDerivation {
   pname = "memorymapping";
-  version = "unstable-2014-02-20";
+  version = "0-unstable-2014-02-20";
 
   src = fetchFromGitHub {
     owner = "NimbusKit";
