From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] sequoia-chameleon-gnupg: pin nettle_3
Date: Sat, 12 Dec 2026 15:19:25 +0000
Message-ID: <601400.patch.91a3ea1abb9e@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/91a3ea1abb9eabc78348c2231c004e617e7e4bda
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151925.j-naHAzfvpaA8IDEqt8Ww1vU8kw67kFYQc3TFn9FULs@z>

---
 pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix b/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix
index 415feafc741f..3ac63cc8b917 100644
--- a/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix
+++ b/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitLab,
   pkg-config,
   makeWrapper,
-  nettle,
+  nettle_3,
   openssl,
   sqlite,
   gnupg,
@@ -34,7 +34,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
-    nettle
+    nettle_3
     openssl
     sqlite
   ];
