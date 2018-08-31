From: "rebelyer" <wzygmuntowicz.zygmuntowicz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qbs: 1.8 -> 1.12
Date: Fri, 31 Aug 2018 18:27:25 +0000
Message-ID: <45877.patch.a4f7bcfac3f8@nixpkgs.nixlore.dev>
In-Reply-To: <45877@nixpkgs.nixlore.dev>
References: <45877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45877/commits/a4f7bcfac3f870ffd625f5561cb2a47e24463516
X-GitHub-Login: w-zygmuntowicz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/qbs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/build-managers/qbs/default.nix b/pkgs/development/tools/build-managers/qbs/default.nix
index dc2d545a7654..2339113dc8ce 100644
--- a/pkgs/development/tools/build-managers/qbs/default.nix
+++ b/pkgs/development/tools/build-managers/qbs/default.nix
@@ -3,13 +3,13 @@
 stdenv.mkDerivation rec {
   name = "qbs-${version}";
 
-  version = "1.8";
+  version = "1.12";
 
   src = fetchFromGitHub {
     owner = "qt-labs";
     repo = "qbs";
-    rev = "fa9c21d6908e0dad805113f570ac883c1dc5067a";
-    sha256 = "1manriz75rav1vldkk829yk1la9md4m872l5ykl9m982i9801d9g";
+    rev = "2440b19b288096e1601674de2ac15c560af469cd";
+    sha256 = "1r90w4d3cvpk8xprn704v5zjgg0ngmvzmzx4xgrxf6m826fq3j3k";
   };
 
   enableParallelBuilding = true;
