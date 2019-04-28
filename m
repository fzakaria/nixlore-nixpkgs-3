From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.PyChromecast: 3.2.0 -> 3.2.1
Date: Sun, 28 Apr 2019 03:06:41 +0000
Message-ID: <60353.patch.190f9bb9cece@nixpkgs.nixlore.dev>
In-Reply-To: <60353@nixpkgs.nixlore.dev>
References: <60353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60353/commits/190f9bb9cece0f83b72ec4a7d2d768420843465d
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/balloob/pychromecast/releases/tag/3.2.1
---
 pkgs/development/python-modules/pychromecast/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pychromecast/default.nix b/pkgs/development/python-modules/pychromecast/default.nix
index 7d0f7da5d96c..f25acb4171a4 100644
--- a/pkgs/development/python-modules/pychromecast/default.nix
+++ b/pkgs/development/python-modules/pychromecast/default.nix
@@ -2,11 +2,11 @@
 
 buildPythonPackage rec {
   pname = "PyChromecast";
-  version = "3.2.0";
+  version = "3.2.1";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0jksh7rb4880kni8iw3hb5q9dm5gi40zmx4r2fwydnpfhadhq5af";
+    sha256 = "16cni9xsg9jwkiqxs7qpha86va6grp7q02nmpnv2240yb0q1xrz1";
   };
 
   disabled = !isPy3k;
