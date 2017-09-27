From: "xd1le" <elisp.vim@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] guile-lint: use https version of homepage
Date: Wed, 27 Sep 2017 13:53:36 +0000
Message-ID: <29850.patch.727fa0d81d9b@nixpkgs.nixlore.dev>
In-Reply-To: <29850@nixpkgs.nixlore.dev>
References: <29850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29850/commits/727fa0d81d9bba2329c032937d66af76750279ed
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/guile/guile-lint/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/guile/guile-lint/default.nix b/pkgs/development/tools/guile/guile-lint/default.nix
index 177e78f6555a..a2e4fd923f9c 100644
--- a/pkgs/development/tools/guile/guile-lint/default.nix
+++ b/pkgs/development/tools/guile/guile-lint/default.nix
@@ -25,7 +25,7 @@ in stdenv.mkDerivation {
 
   meta = {
     description = "Checks syntax and semantics in a Guile program or module";
-    homepage = "http://user42.tuxfamily.org/guile-lint/index.html";
+    homepage = "https://user42.tuxfamily.org/guile-lint/index.html";
     license = "GPL";
   };
 }
