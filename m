From: "stewart" <stewart@chaatz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] added libcouchbase homepage, description and removed rec
Date: Thu, 18 Sep 2014 09:22:47 +0000
Message-ID: <4140.patch.7e9e661ffbed@nixpkgs.nixlore.dev>
In-Reply-To: <4140@nixpkgs.nixlore.dev>
References: <4140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4140/commits/7e9e661ffbeded85f572b778591c1111e62e0e49
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libcouchbase/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/libcouchbase/default.nix b/pkgs/development/libraries/libcouchbase/default.nix
index 6c7a8fa0a624..53faab2af867 100644
--- a/pkgs/development/libraries/libcouchbase/default.nix
+++ b/pkgs/development/libraries/libcouchbase/default.nix
@@ -3,7 +3,7 @@
 , libevent, openssl
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   name = "libcouchbase-2.4.1";
 
   src = fetchgit {
@@ -26,8 +26,8 @@ stdenv.mkDerivation rec {
   ];
 
   meta = {
-    description = "";
-    homepage = "";
+    description = "This is the C client library for Couchbase It communicates with the cluster and speaks the relevant protocols necessary to connect to the cluster and execute data operations.";
+    homepage = "https://github.com/couchbase/libcouchbase";
     license = stdenv.lib.licenses.asl20;
   };
-}
\ No newline at end of file
+}
