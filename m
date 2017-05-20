From: "Alexandre Peyroux" <alex@xn--wxa.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jsbeautifier: 1.6.4 -> 1.6.14
Date: Sat, 20 May 2017 21:14:12 +0000
Message-ID: <25947.patch.b46420b27b55@nixpkgs.nixlore.dev>
In-Reply-To: <25947@nixpkgs.nixlore.dev>
References: <25947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25947/commits/b46420b27b55d03196d6ba2ea9c27a4a6cbd0083
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 16ec795f31bd..a07d2eac4729 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7644,7 +7644,7 @@ in {
   };
 
   jsbeautifier = buildPythonApplication rec {
-    name = "jsbeautifier-1.6.4";
+    name = "jsbeautifier-1.6.14";
 
     propagatedBuildInputs = with self; [ six ];
 
@@ -7652,7 +7652,7 @@ in {
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/j/jsbeautifier/${name}.tar.gz";
-      sha256 = "074n8f4ncz5pf0jkkf6i6by30qnaj5208sszaf9p86kgdigcdaf8";
+      sha256 = "50b2af556aa1da7283a6a92eaa699668312cb91f2ba6b78a4422b1d42af964a2";
     };
 
     meta = {
