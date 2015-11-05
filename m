From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.python_magic: 0.4.6 -> 0.4.10
Date: Thu, 05 Nov 2015 15:05:00 +0000
Message-ID: <10837.patch.68eb1b59c477@nixpkgs.nixlore.dev>
In-Reply-To: <10837@nixpkgs.nixlore.dev>
References: <10837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10837/commits/68eb1b59c47721e3a74be190f2e6cae2f942eb5a
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6382f9290c6f..e1583c172d1b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8653,11 +8653,11 @@ let
 
 
   python_magic = buildPythonPackage rec {
-    name = "python-magic-0.4.6";
+    name = "python-magic-0.4.10";
 
     src = pkgs.fetchurl {
       url = "http://pypi.python.org/packages/source/p/python-magic/${name}.tar.gz";
-      md5 = "07e7a0fea78dd81ed609414c3484df58";
+      sha256 = "1hx2sjd4fdswswj3yydn2azxb59rjmi9b7jzh94lf1wnxijjizbr";
     };
 
     propagatedBuildInputs = with self; [ pkgs.file ];
