From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] pythonPackages.uritemplate: 0.6 -> 3.0.0
Date: Thu, 05 Apr 2018 10:24:18 +0000
Message-ID: <38456.patch.c9dea4fd053b@nixpkgs.nixlore.dev>
In-Reply-To: <38456@nixpkgs.nixlore.dev>
References: <38456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38456/commits/c9dea4fd053b01abfacbf5de69754c23e1728b33
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d12782d21ac5..d7562d48dcd1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16704,11 +16704,11 @@ in {
 
   uritemplate = buildPythonPackage rec {
     pname = "uritemplate";
-    version = "0.6";
+    version = "3.0.0";
 
     src = pkgs.fetchPypi {
       inherit pname version;
-      sha256 = "1zapwg406vkwsirnzc6mwq9fac4az8brm6d9bp5xpgkyxc5263m3";
+      sha256 = "0781gm9g34wa0asc19dx81ng0nqq07igzv3bbvdqmz13pv7469n0";
     };
 
     # No tests in archive
