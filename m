From: "Brandon Elam Barker" <beb82@cornell.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] bumping to 3.2.1.9
Date: Sat, 11 Aug 2018 05:04:39 +0000
Message-ID: <44887.patch.2a66dbc72a30@nixpkgs.nixlore.dev>
In-Reply-To: <44887@nixpkgs.nixlore.dev>
References: <44887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44887/commits/2a66dbc72a30fdb3a52ee77680eda8cac6613643
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ats-pkg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/ats-pkg/default.nix b/pkgs/development/tools/ats-pkg/default.nix
index f199747ddd70..dcbec20f2fee 100644
--- a/pkgs/development/tools/ats-pkg/default.nix
+++ b/pkgs/development/tools/ats-pkg/default.nix
@@ -7,7 +7,7 @@
 , zip-archive, zlib
 }:
 let
-  ats-pkg-version = "3.2.1.8";
+  ats-pkg-version = "3.2.1.9";
 in
 stdenv.mkDerivation rec {
   name = "ats-pkg";
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
     owner = "vmchale";
     repo = "atspkg";
     rev = "${ats-pkg-version}";
-    sha256 = "10ncx90dd4z0hsb0rfr5lvsp8293s8h90k6q0xrfjs67gy0v20c7";
+    sha256 = "0yzvnrnrdxyfx4h6r77qfb4vkzmx6x16p77bpfx1vr67z64krbaf";
   };
   isLibrary = true;
   isExecutable = true;
