From: "mtrsk" <marcos.schonfinkel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Updated pip 19.1.1 -> 19.2.3
Date: Thu, 29 Aug 2019 23:57:36 +0000
Message-ID: <67734.patch.6118a84395bb@nixpkgs.nixlore.dev>
In-Reply-To: <67734@nixpkgs.nixlore.dev>
References: <67734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67734/commits/6118a84395bbd850ace7b568adf3c5f62b07f677
X-GitHub-Login: schonfinkel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pip/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pip/default.nix b/pkgs/development/python-modules/pip/default.nix
index 76f3b0b7176b..125cf0cb3535 100644
--- a/pkgs/development/python-modules/pip/default.nix
+++ b/pkgs/development/python-modules/pip/default.nix
@@ -10,11 +10,11 @@
 
 buildPythonPackage rec {
   pname = "pip";
-  version = "19.1.1";
+  version = "19.2.3";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "44d3d7d3d30a1eb65c7e5ff1173cdf8f7467850605ac7cc3707b6064bddd0958";
+    sha256 = "e7a31f147974362e6c82d84b91c7f2bdf57e4d3163d3d454e6c3e71944d67135";
   };
 
   # pip detects that we already have bootstrapped_pip "installed", so we need
