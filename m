From: "Carl Sverre" <accounts@carlsverre.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] mutagen: 1.32 -> 1.34
Date: Thu, 24 Nov 2016 03:29:17 +0000
Message-ID: <20675.patch.555928c22863@nixpkgs.nixlore.dev>
In-Reply-To: <20675@nixpkgs.nixlore.dev>
References: <20675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20675/commits/555928c228634b4c372f38e6ea5c320c1662711b
X-GitHub-Login: carlsverre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c38f6aafaaf2..d9c6c0237801 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14761,11 +14761,11 @@ in {
   };
 
   mutagen = buildPythonPackage (rec {
-    name = "mutagen-1.32";
+    name = "mutagen-1.34";
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/m/mutagen/${name}.tar.gz";
-      sha256 = "1d9sxl442xjj7pdyjj5h0dsjyd7d3wqswr8icqqgqdmg9k8dw8bp";
+      sha256 = "06anfzpjajwwh25n3afavwafrix3abahgwfr2zinrhqh2w98kw5s";
     };
 
     # Needed for tests only
