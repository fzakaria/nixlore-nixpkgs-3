From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] azure-sdk-for-cpp.c-shared-utility: fix version date
Date: Thu, 21 May 2026 14:28:33 +0000
Message-ID: <522675.patch.1eb32b99983f@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/1eb32b99983f3d8deb43405c76d917fb057fa7bf
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Azure/azure-c-shared-utility/commit/772a4f8bc338140b4a0f404cf9c344283c5c937f was made at 2025-01-28
---
 .../libraries/azure-sdk-for-cpp/c-shared-utility.nix            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/c-shared-utility.nix b/pkgs/development/libraries/azure-sdk-for-cpp/c-shared-utility.nix
index 62f2b95eec9e..26fae2252ef4 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/c-shared-utility.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/c-shared-utility.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation {
   pname = "azure-c-shared-utility";
   # Same version as in VCPKG as of July 2025.
   # https://github.com/microsoft/vcpkg/blob/master/ports/azure-c-shared-utility/portfile.cmake
-  version = "LTS_07_2022_Ref02-unstable-2025-03-31";
+  version = "LTS_07_2022_Ref02-unstable-2025-01-28";
 
   src = fetchFromGitHub {
     owner = "Azure";
