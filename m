From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onefetch: 3.2.0 -> 3.5.0
Date: Sun, 22 Nov 2026 01:10:40 +0000
Message-ID: <591546.patch.b084e06e03c2@nixpkgs.nixlore.dev>
In-Reply-To: <591546@nixpkgs.nixlore.dev>
References: <591546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591546/commits/b084e06e03c29cbeb55807e587b3ce880fdd2179
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onefetch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/on/onefetch/package.nix b/pkgs/by-name/on/onefetch/package.nix
index e3b7e90b65eb..8f1c368f79d3 100644
--- a/pkgs/by-name/on/onefetch/package.nix
+++ b/pkgs/by-name/on/onefetch/package.nix
@@ -16,7 +16,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "onefetch";
-  version = "3.2.0";
+  version = "3.5.0";
   # Use the system zstd library.
   env.ZSTD_SYS_USE_PKG_CONFIG = "1";
 
@@ -24,10 +24,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "o2sh";
     repo = "onefetch";
     tag = finalAttrs.version;
-    hash = "sha256-deGpYwdqCSYPGtM2GaecwCXCCE3wixTbdot6YwjfImk=";
+    hash = "sha256-zzlW1rHeKdvLOgdmoQMelN+iaqc+GA+gRngmFNyCRqA=";
   };
 
-  cargoHash = "sha256-omR/5jKnjDWta1gj7e0Zha5B9IlzBdm16YJf8fOTDdk=";
+  cargoHash = "sha256-9Mslt1VebQ2btC/Lfv2Kq+/mPifUI4tgkD8t4ZSUbCE=";
 
   nativeBuildInputs = [
     cmake
