From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] boost-build: drop spurious version infix
Date: Tue, 27 Jun 2017 13:15:45 +0000
Message-ID: <26903.patch.33adb080803d@nixpkgs.nixlore.dev>
In-Reply-To: <26903@nixpkgs.nixlore.dev>
References: <26903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26903/commits/33adb080803dae5ab8f5cf62aa0e9dc25130fab2
X-GitHub-Login: ivan-tkatchev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/boost-build/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/boost-build/default.nix b/pkgs/development/tools/boost-build/default.nix
index 39dd0069b4c6..89c1b560eaca 100644
--- a/pkgs/development/tools/boost-build/default.nix
+++ b/pkgs/development/tools/boost-build/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchFromGitHub }:
 
 stdenv.mkDerivation rec {
-  name = "boost-build-2.0-${version}";
+  name = "boost-build-${version}";
   version = "2016.03";
 
   src = fetchFromGitHub {
