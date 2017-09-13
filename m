From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jupyter_console: 5.0.0 -> 5.1.0
Date: Wed, 13 Sep 2017 08:08:12 +0000
Message-ID: <29303.patch.404d94aa2dde@nixpkgs.nixlore.dev>
In-Reply-To: <29303@nixpkgs.nixlore.dev>
References: <29303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29303/commits/404d94aa2dde372b551f6ca8b7ee909e7aab8449
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0d89d6bd8d76..fd4b893f2127 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6966,12 +6966,12 @@ in {
   };
 
   jupyter_console = buildPythonPackage rec {
-    version = "5.0.0";
+    version = "5.1.0";
     name = "jupyter_console-${version}";
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/j/jupyter_console/${name}.tar.gz";
-      sha256 = "7ddfc8cc49921b0ed852500928922e637f9188358c94b5c76339a5a8f9ac4c11";
+      sha256 = "1myg8fs7ffvy3jm3pvx86xgzpkwa68csh3v9sply22q7zr6sxd6h";
     };
 
     buildInputs = with self; [ nose ];
