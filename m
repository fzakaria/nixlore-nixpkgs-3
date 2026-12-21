From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rbitcoin: 0.10.2 -> 0.10.3
Date: Mon, 21 Dec 2026 01:31:32 +0000
Message-ID: <605300.patch.c060df0fb00b@nixpkgs.nixlore.dev>
In-Reply-To: <605300@nixpkgs.nixlore.dev>
References: <605300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605300/commits/c060df0fb00bb22a81b514acb323bf0064796af0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rb/rbitcoin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rb/rbitcoin/package.nix b/pkgs/by-name/rb/rbitcoin/package.nix
index 478e024cd500..5d38fd5a19d2 100644
--- a/pkgs/by-name/rb/rbitcoin/package.nix
+++ b/pkgs/by-name/rb/rbitcoin/package.nix
@@ -10,16 +10,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "rbitcoin";
-  version = "0.10.2";
+  version = "0.10.3";
 
   src = fetchFromGitHub {
     owner = "rbitcoin-org";
     repo = "rbitcoin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-blgRST8Q/HkdwHSfv/sRcJY2Xnc5qOuSgEjhdetnlTA=";
+    hash = "sha256-vOGEt8wILzP7bEi5OdZxe+t52dLWtkuzlRgLib/BuSM=";
   };
 
-  cargoHash = "sha256-DGvItANF6R6hvnh2kgp8q+YvZhl7i/ccGqyS0ESdP48=";
+  cargoHash = "sha256-Ko0YZKuieznXYjvJCTA813JvBNVuCqFoU2lAFZRAgjU=";
 
   cargoBuildFlags = [
     "-p"
