From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] txr: 227 -> 228
Date: Fri, 29 Nov 2019 20:51:51 +0000
Message-ID: <74681.patch.f789f037221f@nixpkgs.nixlore.dev>
In-Reply-To: <74681@nixpkgs.nixlore.dev>
References: <74681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74681/commits/f789f037221f38fb05fba871388ba2665814d254
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

http://www.kylheku.com/cgit/txr/tree/RELNOTES?id=txr-228
---
 pkgs/tools/misc/txr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/txr/default.nix b/pkgs/tools/misc/txr/default.nix
index b7d348bc74c0..a9bf126e24ce 100644
--- a/pkgs/tools/misc/txr/default.nix
+++ b/pkgs/tools/misc/txr/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "txr";
-  version = "227";
+  version = "228";
 
   src = fetchurl {
     url = "http://www.kylheku.com/cgit/txr/snapshot/${pname}-${version}.tar.bz2";
-    sha256 = "1vhkg4fbfjzgpki9vjdx29s2w61yw2k35p2srhqhl7k1sqzfprzs";
+    sha256 = "18rcfrjl6slmqbxcf6kc7kss1q7654hddkzqvshipawyvfy0ay3m";
   };
 
   nativeBuildInputs = [ bison flex ];
