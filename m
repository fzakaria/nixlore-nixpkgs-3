From: "Daniel Poelzleithner" <git@poelzi.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fix long description
Date: Tue, 07 Aug 2018 23:26:44 +0000
Message-ID: <44646.patch.87b8a1a48a56@nixpkgs.nixlore.dev>
In-Reply-To: <44646@nixpkgs.nixlore.dev>
References: <44646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44646/commits/87b8a1a48a56e4b2b7c2f283a6ba677659d739eb
X-GitHub-Login: poelzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/brother_ql/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/brother_ql/default.nix b/pkgs/development/python-modules/brother_ql/default.nix
index 2f25ac7b8348..e66d7abbed01 100644
--- a/pkgs/development/python-modules/brother_ql/default.nix
+++ b/pkgs/development/python-modules/brother_ql/default.nix
@@ -14,9 +14,9 @@ buildPythonPackage rec {
   propagatedBuildInputs = [ future packbits pillow pyusb ];
 
   meta = with stdenv.lib; {
-    description = ''Python package for the raster language protocol of the Brother QL series\
-                   label printers (QL-500, QL-550, QL-570, QL-700, QL-710W, QL-720NW, QL-800,\
-                   QL-820NWB, QL-1050 and more)'';
+    description = "Python package for the raster language protocol of the Brother QL series label printers";
+    long_description = ''Python package for the raster language protocol of the Brother QL series label printers
+     (QL-500, QL-550, QL-570, QL-700, QL-710W, QL-720NW, QL-800, QL-820NWB, QL-1050 and more)'';
     homepage = https://github.com/pklaus/brother_ql;
     license = licenses.gpl3;
     maintainers = with maintainers; [ poelzi ];
