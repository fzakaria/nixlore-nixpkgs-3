From: "Antoine Eiche" <lewo@abesis.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.nilearn: 0.2.5 -> 0.3.1
Date: Sun, 10 Sep 2017 08:43:41 +0000
Message-ID: <29178.patch.cdfd830e5e34@nixpkgs.nixlore.dev>
In-Reply-To: <29178@nixpkgs.nixlore.dev>
References: <29178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29178/commits/cdfd830e5e3445805e50bfc73f4b51eaace71679
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index abd2de9ae405..228c58b84138 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13288,7 +13288,7 @@ in {
   };
 
   nilearn = buildPythonPackage rec {
-    version = "0.2.5";
+    version = "0.3.1";
     name = "nilearn-${version}";
 
     # package seems to attempt Python 3 compatibility, but throws UnicodeDecodeError when building:
@@ -13296,7 +13296,7 @@ in {
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/n/nilearn/${name}.tar.gz";
-      sha256 = "1lmkrzr5x2yp129v2fvckrbdzf2kpcivdg9cacl519l3mb0acdv9";
+      sha256 = "0kkarh5cdcd2czs0bf0s1g51qas84mfxfq0dzd7k5h5l0qr4zy06";
     };
 
     checkPhase = "nosetests --exclude with_expand_user nilearn/tests";
