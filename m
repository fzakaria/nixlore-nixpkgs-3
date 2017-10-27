From: =?utf-8?q?Ertugrul_S=C3=B6ylemez?= <erso@intelego.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python: pymysql 0.6.6 -> 0.7.11
Date: Fri, 27 Oct 2017 08:32:19 +0000
Message-ID: <30858.patch.730d86838277@nixpkgs.nixlore.dev>
In-Reply-To: <30858@nixpkgs.nixlore.dev>
References: <30858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30858/commits/730d868382777e6a564f56446db70f921883ab86
X-GitHub-Login: esoeylemez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cf670a40c6cc..fde3c3735e65 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12542,11 +12542,11 @@ in {
 
   pymysql = buildPythonPackage rec {
     name = "pymysql-${version}";
-    version = "0.6.6";
+    version = "0.7.11";
     src = pkgs.fetchgit {
       url = https://github.com/PyMySQL/PyMySQL.git;
-      rev = "refs/tags/pymysql-${version}";
-      sha256 = "0kpw11rxpyyhs9b139hxhbnx9n5kzjjw10wgwvhnf9m3mv7j4n71";
+      rev = "refs/tags/v${version}";
+      sha256 = "1faski6ywwblnypqcia0sv6aazxd519bys2x4l635cr6f6qkhn61";
     };
 
     buildInputs = with self; [ unittest2 ];
