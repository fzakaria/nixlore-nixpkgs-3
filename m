From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rbitcoin: 0.10.3 -> 0.11.0
Date: Sat, 02 Jan 2027 13:28:27 +0000
Message-ID: <610561.patch.476f8274bdc2@nixpkgs.nixlore.dev>
In-Reply-To: <610561@nixpkgs.nixlore.dev>
References: <610561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610561/commits/476f8274bdc218b5a210e06a32f37c9ee44830ab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rb/rbitcoin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rb/rbitcoin/package.nix b/pkgs/by-name/rb/rbitcoin/package.nix
index 5d38fd5a19d2..3aecf25e431d 100644
--- a/pkgs/by-name/rb/rbitcoin/package.nix
+++ b/pkgs/by-name/rb/rbitcoin/package.nix
@@ -10,16 +10,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "rbitcoin";
-  version = "0.10.3";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
     owner = "rbitcoin-org";
     repo = "rbitcoin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vOGEt8wILzP7bEi5OdZxe+t52dLWtkuzlRgLib/BuSM=";
+    hash = "sha256-jG3HIwI+v7+6JdZ7IIztvljVBklThQsGA04NLaE7+7o=";
   };
 
-  cargoHash = "sha256-Ko0YZKuieznXYjvJCTA813JvBNVuCqFoU2lAFZRAgjU=";
+  cargoHash = "sha256-bLuz1BwmsSKGqvEWrOoiDuvOn6JIRoXZxYRKg5Svz+I=";
 
   cargoBuildFlags = [
     "-p"
