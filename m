From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] azure-sdk-for-cpp.umock-c: fix version date
Date: Thu, 21 May 2026 14:27:59 +0000
Message-ID: <522675.patch.a267d7f5853a@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/a267d7f5853a7d7499e5d1bd0026bef724d0304e
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Azure/umock-c/commit/504193e65d1c2f6eb50c15357167600a296df7ff was made at 2020-03-04
---
 pkgs/development/libraries/azure-sdk-for-cpp/umock-c.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/umock-c.nix b/pkgs/development/libraries/azure-sdk-for-cpp/umock-c.nix
index a56250ef4d30..9556fda4240e 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/umock-c.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/umock-c.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation {
   pname = "azure-umock-c";
   # Same version as in VCPKG as of February 2025.
   # https://github.com/microsoft/vcpkg/blob/master/ports/umock-c/portfile.cmake
-  version = "1.1.0-unstable-2022-01-21";
+  version = "1.1.0-unstable-2020-03-04";
 
   src = fetchFromGitHub {
     owner = "Azure";
