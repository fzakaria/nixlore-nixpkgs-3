From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] azure-sdk-for-cpp.macro-utils-c: fix version date
Date: Thu, 21 May 2026 14:27:56 +0000
Message-ID: <522675.patch.daf072cfe0f1@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/daf072cfe0f1726ddbd577665a212467b67d96ca
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Azure/macro-utils-c/commit/5926caf4e42e98e730e6d03395788205649a3ada was made at 2019-10-17
---
 pkgs/development/libraries/azure-sdk-for-cpp/macro-utils-c.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/macro-utils-c.nix b/pkgs/development/libraries/azure-sdk-for-cpp/macro-utils-c.nix
index aa9deaeb48d7..d167588259f2 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/macro-utils-c.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/macro-utils-c.nix
@@ -8,7 +8,7 @@ stdenv.mkDerivation {
   # Same version as in VCPKG as of February 2025.
   # https://github.com/microsoft/vcpkg/blob/master/ports/azure-macro-utils-c/portfile.cmake
   pname = "azure-macro-utils-c";
-  version = "1.1.0-unstable-2022-01-21";
+  version = "1.1.0-unstable-2019-10-17";
 
   src = fetchFromGitHub {
     owner = "Azure";
