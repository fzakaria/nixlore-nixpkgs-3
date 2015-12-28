From: "Arda Xi" <arda@ardaxi.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] pythonPackages.carbon: 0.9.12 -> 0.9.15
Date: Mon, 28 Dec 2015 20:46:25 +0000
Message-ID: <12004.patch.114c4f81f5fb@nixpkgs.nixlore.dev>
In-Reply-To: <12004@nixpkgs.nixlore.dev>
References: <12004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12004/commits/114c4f81f5fb5d172d44c2b41e6f08d3a12e1a39
X-GitHub-Login: ArdaXi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3ff498f83399..6a2f5195b09c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21278,11 +21278,11 @@ in modules // {
 
   carbon = buildPythonPackage rec {
     name = "carbon-${version}";
-    version = "0.9.12";
+    version = "0.9.15";
 
     src = pkgs.fetchurl {
       url = "https://pypi.python.org/packages/source/c/carbon/${name}.tar.gz";
-      md5 = "66967d5a622fd29973838fcd10eb34f3";
+      sha256 = "0bjx6r6mlq1irc7c5wrfsv80sss32jzsfrmai85grii6fz9vc7gh";
     };
 
     propagatedBuildInputs = with self; [ whisper txamqp zope_interface twisted ];
