From: "Oliver Dunkl" <oliver.dunkl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python-packages: pafy 0.5.0 -> 0.5.2
Date: Thu, 15 Sep 2016 19:15:15 +0000
Message-ID: <18635.patch.03eb5317656b@nixpkgs.nixlore.dev>
In-Reply-To: <18635@nixpkgs.nixlore.dev>
References: <18635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18635/commits/03eb5317656b22be66d574f571c6e07c19b0a790
X-GitHub-Login: odi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 40f17c88b0a9..151cce151a26 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -28405,11 +28405,11 @@ in modules // {
 
   pafy = buildPythonPackage rec {
     name = "pafy-${version}";
-    version = "0.5.0";
+    version = "0.5.2";
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/p/pafy/${name}.tar.gz";
-      sha256 = "1q699dcnq34nfgm0bg8mp5krhzk9cyirqdcadhs9al4fa5410igw";
+      sha256 = "1ckvrypyvb7jbqlgwdz0y337ajagjv7dgxyns326nqwypn1wpq0i";
     };
 
     # No tests included in archive
