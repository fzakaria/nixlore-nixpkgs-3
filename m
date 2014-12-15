From: "Stewart Mackenzie" <setori88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcouchbase version bump from 2.4.1 -> 2.4.4
Date: Mon, 15 Dec 2014 06:02:21 +0000
Message-ID: <5339.patch.5175d04977ec@nixpkgs.nixlore.dev>
In-Reply-To: <5339@nixpkgs.nixlore.dev>
References: <5339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5339/commits/5175d04977ecdf7dd12c51cf24f2564301b03e9a
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libcouchbase/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/libcouchbase/default.nix b/pkgs/development/libraries/libcouchbase/default.nix
index a29107c38967..841edd3dff61 100644
--- a/pkgs/development/libraries/libcouchbase/default.nix
+++ b/pkgs/development/libraries/libcouchbase/default.nix
@@ -2,11 +2,11 @@
 pkgconfig, perl, git, libevent, openssl}:
 
 stdenv.mkDerivation {
-  name = "libcouchbase-2.4.1";
+  name = "libcouchbase-2.4.4";
   src = fetchgit {
     url = "https://github.com/couchbase/libcouchbase.git";
-    rev = "bd3a20f9e18a69dca199134956fd4ad3e1b80ca8";
-    sha256 = "0gimvfxvbmhm6zy4vgs2630ygilhryxl8apfmv3iqs23pafwzm8r";
+    rev = "4410eebcd813844b6cd6f9c7eeb4ab3dfa2ab8ac";
+    sha256 = "02lzv5l6fvnqr2l9bqfha0pzkzlzjfddn3w5zcbjz36kw4p2p4h9";
     leaveDotGit = true;
   };
 
@@ -24,6 +24,5 @@ stdenv.mkDerivation {
     homepage = "https://github.com/couchbase/libcouchbase";
     license = stdenv.lib.licenses.asl20;
     platforms = stdenv.lib.platforms.unix;
-
   };
 }
\ No newline at end of file
