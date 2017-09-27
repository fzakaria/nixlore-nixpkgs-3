From: "xd1le" <elisp.vim@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] guile-lint: remove package name prefix from meta.description
Date: Wed, 27 Sep 2017 13:53:35 +0000
Message-ID: <29850.patch.f311898f671f@nixpkgs.nixlore.dev>
In-Reply-To: <29850@nixpkgs.nixlore.dev>
References: <29850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29850/commits/f311898f671fde65af97a1c1e6eb138a55d7e033
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/guile/guile-lint/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/guile/guile-lint/default.nix b/pkgs/development/tools/guile/guile-lint/default.nix
index 66891dea62a4..177e78f6555a 100644
--- a/pkgs/development/tools/guile/guile-lint/default.nix
+++ b/pkgs/development/tools/guile/guile-lint/default.nix
@@ -24,7 +24,7 @@ in stdenv.mkDerivation {
   doCheck = true;
 
   meta = {
-    description = "Guile-Lint checks syntax and semantics in a Guile program or module";
+    description = "Checks syntax and semantics in a Guile program or module";
     homepage = "http://user42.tuxfamily.org/guile-lint/index.html";
     license = "GPL";
   };
