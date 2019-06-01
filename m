From: =?utf-8?q?Josef_Kemetm=C3=BCller?= <josef.kemetmueller@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tora: 3.1 -> unstable-2019-04-10
Date: Sat, 01 Jun 2019 14:11:25 +0000
Message-ID: <62398.patch.bbb1b9f87f56@nixpkgs.nixlore.dev>
In-Reply-To: <62398@nixpkgs.nixlore.dev>
References: <62398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62398/commits/bbb1b9f87f56163d0071f4f9cbb2dfe1b3217d79
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/tora/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/tora/default.nix b/pkgs/development/tools/tora/default.nix
index 5b46b975cf7f..309f295841fb 100644
--- a/pkgs/development/tools/tora/default.nix
+++ b/pkgs/development/tools/tora/default.nix
@@ -6,13 +6,13 @@ let
 
 in mkDerivation rec {
   name = "tora-${version}";
-  version = "3.1";
+  version = "unstable-2019-04-10";
 
   src = fetchFromGitHub {
     owner  = "tora-tool";
     repo   = "tora";
-    rev    = "v${version}";
-    sha256 = "0wninl10bcgiljf6wnhn2rv8kmzryw78x5qvbw8s2zfjlnxjsbn7";
+    rev    = "e907709e14104ec486b51520c8195267bcc5050e";
+    sha256 = "14c5lshphixz64kgkxcgp33pg49a8nvdbz03z8l8lldwpkn8ayiq";
   };
 
   nativeBuildInputs = [ cmake extra-cmake-modules makeWrapper ];
