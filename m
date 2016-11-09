From: =?utf-8?q?Stefan_G=C3=B6tz?= <stefan.goetz@uni-ulm.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] youtube-dl: 2016-11-04 -> 2016-11-08.1
Date: Wed, 09 Nov 2016 21:47:49 +0000
Message-ID: <20292.patch.6726d0a4e6e2@nixpkgs.nixlore.dev>
In-Reply-To: <20292@nixpkgs.nixlore.dev>
References: <20292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20292/commits/6726d0a4e6e239d7a23541ec7e90f604806e0280
X-GitHub-Login: goetzst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/youtube-dl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/youtube-dl/default.nix b/pkgs/tools/misc/youtube-dl/default.nix
index d1ba3ced99bc..a2dd91e83bc9 100644
--- a/pkgs/tools/misc/youtube-dl/default.nix
+++ b/pkgs/tools/misc/youtube-dl/default.nix
@@ -15,11 +15,11 @@ with stdenv.lib;
 buildPythonApplication rec {
 
   name = "youtube-dl-${version}";
-  version = "2016.11.04";
+  version = "2016.11.08.1";
 
   src = fetchurl {
     url = "https://yt-dl.org/downloads/${version}/${name}.tar.gz";
-    sha256 = "9622b29b81587278a00e39e4206e7c52555d240cbbb44242f237660169e8d531";
+    sha256 = "95d45438254c949952127b269451da861682fb06a7ef62b5f5dc75bc40bfaeeb";
   };
 
   buildInputs = [ makeWrapper zip ] ++ optional generateManPage pandoc;
