From: "Will Dietz" <github@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/83] ddrescue: 1.23 -> 1.24 (#56484)
Date: Wed, 06 Mar 2019 07:42:48 +0000
Message-ID: <56935.patch.dd07dbde31ed@nixpkgs.nixlore.dev>
In-Reply-To: <56935@nixpkgs.nixlore.dev>
References: <56935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56935/commits/dd07dbde31ed15ab3e99d4e42dfdbb220060dde0
X-GitHub-Login: rydnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

http://lists.gnu.org/archive/html/info-gnu/2019-02/msg00012.html
(cherry picked from commit 63ca967f5cbc592fd41ae30f8b0514ddffbfeea2)
---
 pkgs/tools/system/ddrescue/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/system/ddrescue/default.nix b/pkgs/tools/system/ddrescue/default.nix
index 22348ea6ebc7..c2d3b33c7490 100644
--- a/pkgs/tools/system/ddrescue/default.nix
+++ b/pkgs/tools/system/ddrescue/default.nix
@@ -3,11 +3,11 @@
 }:
 
 stdenv.mkDerivation rec {
-  name = "ddrescue-1.23";
+  name = "ddrescue-1.24";
 
   src = fetchurl {
     url = "mirror://gnu/ddrescue/${name}.tar.lz";
-    sha256 = "13cd6c0x91zq10vdlyl6r5rib47bmsn5sshmkin3igwj8pa2vbm9";
+    sha256 = "11qh0bbzf00mfb4yq35gnv5m260k4d7q9ixklry6bqvhvvp3ypab";
   };
 
   nativeBuildInputs = [ lzip ];
