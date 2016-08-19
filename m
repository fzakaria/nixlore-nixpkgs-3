From: "Linus Arver" <linusarver@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sage: fix old versions mirror
Date: Fri, 19 Aug 2016 09:19:04 +0000
Message-ID: <17842.patch.a9a408c6a3f4@nixpkgs.nixlore.dev>
In-Reply-To: <17842@nixpkgs.nixlore.dev>
References: <17842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17842/commits/a9a408c6a3f4789c1a9696a8a484ce4ed19cf12b
X-GitHub-Login: listx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/mirrors.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchurl/mirrors.nix b/pkgs/build-support/fetchurl/mirrors.nix
index 5ae5eb105e79..68f93c219e77 100644
--- a/pkgs/build-support/fetchurl/mirrors.nix
+++ b/pkgs/build-support/fetchurl/mirrors.nix
@@ -361,7 +361,7 @@ rec {
     http://ftp.ntua.gr/pub/sagemath/src/
 
     # Old versions
-    http://sagemath.org/src-old/
+    http://old.files.sagemath.org/src-old/
   ];
 
   # MySQL mirrors
