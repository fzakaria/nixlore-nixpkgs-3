From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python27Packages.nine: 1.0.0 -> 1.1.0
Date: Sat, 09 May 2020 15:22:47 +0000
Message-ID: <87396.patch.c6f5cd4c5aec@nixpkgs.nixlore.dev>
In-Reply-To: <87396@nixpkgs.nixlore.dev>
References: <87396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87396/commits/c6f5cd4c5aec8b9bfde1c5c46d0060be9731859b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nine/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nine/default.nix b/pkgs/development/python-modules/nine/default.nix
index 8882b6ae7456..7f98a396a4d8 100644
--- a/pkgs/development/python-modules/nine/default.nix
+++ b/pkgs/development/python-modules/nine/default.nix
@@ -5,11 +5,11 @@
 
 buildPythonPackage rec {
   pname = "nine";
-  version = "1.0.0";
+  version = "1.1.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "3064fbeb512e756a415606a1399f49c22de867d5ac7e2b6c91c35e757d3af42d";
+    sha256 = "1givimwypxkvsgckhr4laz4k6h5gsb0mghm9bk93f5il4rinpag8";
   };
 
   meta = with stdenv.lib; {
