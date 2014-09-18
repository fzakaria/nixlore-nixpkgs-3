From: "stewart" <stewart@chaatz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] changed sha256 for libcouchbase
Date: Thu, 18 Sep 2014 09:22:48 +0000
Message-ID: <4140.patch.c7d625a65ed4@nixpkgs.nixlore.dev>
In-Reply-To: <4140@nixpkgs.nixlore.dev>
References: <4140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4140/commits/c7d625a65ed48d99cd22275d40f5e93d4be76997
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libcouchbase/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libcouchbase/default.nix b/pkgs/development/libraries/libcouchbase/default.nix
index 53faab2af867..f57998d70d48 100644
--- a/pkgs/development/libraries/libcouchbase/default.nix
+++ b/pkgs/development/libraries/libcouchbase/default.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation {
   src = fetchgit {
     url = "https://github.com/couchbase/libcouchbase.git";
     rev = "bd3a20f9e18a69dca199134956fd4ad3e1b80ca8";
-    sha256 = "6bc4e9e8cea7d1b5e404457adb80905c39ae9a206d516c10d64597a330f069cb";
+    sha256 = "1jv9y0qa75s5sq86qlbd42dawfawj20dnyj50kjbbld7rvlfki3b";
     leaveDotGit = true;
   };
 
