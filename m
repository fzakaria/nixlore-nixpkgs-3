From: "Ente" <ducksource@duckpond.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] hopper: nixpkgs-fmt
Date: Wed, 11 Dec 2019 17:45:24 +0000
Message-ID: <75522.patch.bb517428021a@nixpkgs.nixlore.dev>
In-Reply-To: <75522@nixpkgs.nixlore.dev>
References: <75522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75522/commits/bb517428021ab1670f8532ad3d417436b3652ff4
X-GitHub-Login: Enteee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/analysis/hopper/default.nix         | 26 +++++++++----------
 1 file changed, 12 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/tools/analysis/hopper/default.nix b/pkgs/development/tools/analysis/hopper/default.nix
index 5786bacd7a9d..78be246eb878 100644
--- a/pkgs/development/tools/analysis/hopper/default.nix
+++ b/pkgs/development/tools/analysis/hopper/default.nix
@@ -1,19 +1,17 @@
-{
-  stdenv, fetchurl, lib,
-
-  autoPatchelfHook,
-
-  wrapQtAppsHook,
-
-  libbsd,
-  python27,
-  gmpxx,
-
-  ncurses5,
-  gnustep,
+{ stdenv
+, fetchurl
+, lib
+, autoPatchelfHook
+, wrapQtAppsHook
+, libbsd
+, python27
+, gmpxx
+, ncurses5
+, gnustep
+,
 }:
 stdenv.mkDerivation rec {
-  pname    = "hopper";
+  pname = "hopper";
   version = "4.5.19";
   rev = "v${lib.versions.major version}";
 
