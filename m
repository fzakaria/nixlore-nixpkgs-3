From: "Rahul Gopinath" <rahul@gopinath.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/20] dbfread: Enable python3
Date: Mon, 01 May 2017 19:18:25 +0000
Message-ID: <25404.patch.918773356d9a@nixpkgs.nixlore.dev>
In-Reply-To: <25404@nixpkgs.nixlore.dev>
References: <25404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25404/commits/918773356d9a9c0923ddde97bdf1ca5de2453ba7
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a4900cfe04d4..69dc1c314238 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -249,7 +249,6 @@ in {
 
   dbfread = buildPythonPackage rec {
     name = "dbfread-2.0.5";
-    disabled = isPy3k;
 
     meta = {
       description = "Read DBF Files with Python";
