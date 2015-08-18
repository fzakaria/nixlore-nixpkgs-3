From: "Daniel Brockman" <daniel@brockman.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] botocore: 1.1.4 -> 1.1.7
Date: Tue, 18 Aug 2015 09:30:00 +0000
Message-ID: <9321.patch.3c3324802f15@nixpkgs.nixlore.dev>
In-Reply-To: <9321@nixpkgs.nixlore.dev>
References: <9321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9321/commits/3c3324802f159e253d7d11436d2ac426ac5d6331
X-GitHub-Login: dbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index af21cc6d6e1d..70b321be27fd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1498,12 +1498,12 @@ let
   };
 
   botocore = buildPythonPackage rec {
-    version = "1.1.4";
+    version = "1.1.7";
     name = "botocore-${version}";
 
     src = pkgs.fetchurl {
       url = "https://pypi.python.org/packages/source/b/botocore/${name}.tar.gz";
-      sha256 = "1wbbaj0y6bfzsh61hgnnssn5j8m93r6r2m5r1jmlf6iz3l9gqkkp";
+      sha256 = "0qwn97z6h1ysk5dq8aaq19ypxx9fds4na4ka6zfm8cclzzqa9z5r";
     };
 
     propagatedBuildInputs =
