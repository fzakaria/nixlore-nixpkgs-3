From: "desiderius" <didier@devroye.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.redis: 2.10.3 -> 2.10.5
Date: Wed, 17 Feb 2016 09:53:45 +0000
Message-ID: <13063.patch.15a1a72c4e86@nixpkgs.nixlore.dev>
In-Reply-To: <13063@nixpkgs.nixlore.dev>
References: <13063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13063/commits/15a1a72c4e8654c8a1031366c9976b2ef9efdc56
X-GitHub-Login: desiderius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cfb92eb5b8a7..12a74cf94417 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17764,11 +17764,11 @@ in modules // {
   };
 
   redis = buildPythonPackage rec {
-    name = "redis-2.10.3";
+    name = "redis-2.10.5";
 
     src = pkgs.fetchurl {
       url = "https://pypi.python.org/packages/source/r/redis/${name}.tar.gz";
-      sha256 = "1701qjwn4n05q90fdg4bsg96s27xf5s4hsb4gxhv3xk052q3gyx4";
+      sha256 = "0csmrkxb29x7xs9b51zplwkkq2hwnbh9jns1g85dykn5rxmaxysx";
     };
 
     # tests require a running redis
