From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] ripasso-cursive: pin nettle_3
Date: Sat, 12 Dec 2026 15:19:38 +0000
Message-ID: <601400.patch.c33c552e3342@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/c33c552e3342a457d41bb4943319f61536b335e3
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151938.r3hwGgBl01eXM3dL3o73g-2-4rcuTEOSJULYKVmnizE@z>

---
 pkgs/by-name/ri/ripasso-cursive/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ri/ripasso-cursive/package.nix b/pkgs/by-name/ri/ripasso-cursive/package.nix
index fb5e4b50300b..47ce314f2a51 100644
--- a/pkgs/by-name/ri/ripasso-cursive/package.nix
+++ b/pkgs/by-name/ri/ripasso-cursive/package.nix
@@ -13,7 +13,7 @@
 
   # buildInputs
   libgpg-error,
-  nettle,
+  nettle_3,
   openssl,
   libxcb,
 
@@ -51,7 +51,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     gpgme
     libgpg-error
-    nettle
+    nettle_3
     openssl
     libxcb
   ];
