From: "Nikita Karetnikov" <nikita@karetnikov.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] haskell-resource-pool: update to version 0.2.3.2
Date: Tue, 27 Jan 2015 23:04:35 +0000
Message-ID: <6009.patch.31d32ab7b60c@nixpkgs.nixlore.dev>
In-Reply-To: <6009@nixpkgs.nixlore.dev>
References: <6009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6009/commits/31d32ab7b60cc19df34de0e1ca0efc0d865b94ed
X-GitHub-Login: nkaretnikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/resource-pool/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/haskell/resource-pool/default.nix b/pkgs/development/libraries/haskell/resource-pool/default.nix
index cb43b927c2e8..76492381c7a1 100644
--- a/pkgs/development/libraries/haskell/resource-pool/default.nix
+++ b/pkgs/development/libraries/haskell/resource-pool/default.nix
@@ -6,8 +6,8 @@
 
 cabal.mkDerivation (self: {
   pname = "resource-pool";
-  version = "0.2.3.1";
-  sha256 = "02fpw5jfzcdhijx8mfpb6j4c8sxl36f04i2nx3cbivh9yhbgqr92";
+  version = "0.2.3.2";
+  sha256 = "04mw8b9djb14zp4rdi6h7mc3zizh597ffiinfbr4m0m8psifw9w6";
   buildDepends = [
     hashable monadControl stm time transformers transformersBase vector
   ];
