From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python27Packages.ijson: 2.6.1 -> 3.0.3
Date: Sat, 09 May 2020 02:48:15 +0000
Message-ID: <87320.patch.a1c9b7fe2f2e@nixpkgs.nixlore.dev>
In-Reply-To: <87320@nixpkgs.nixlore.dev>
References: <87320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87320/commits/a1c9b7fe2f2ea72f1a944804074a2f6e0d9d9216
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ijson/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ijson/default.nix b/pkgs/development/python-modules/ijson/default.nix
index 9374d8939c39..45f5d0025ebc 100644
--- a/pkgs/development/python-modules/ijson/default.nix
+++ b/pkgs/development/python-modules/ijson/default.nix
@@ -2,11 +2,11 @@
 
 buildPythonPackage rec {
   pname = "ijson";
-  version = "2.6.1";
+  version = "3.0.3";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1l034zq23315icym2n0zppa5lwpdll3mvavmyjbiryxb4c5wdsvm";
+    sha256 = "1774vhabygdiq1avkir5nmavcxrr5npx5nnr6anxgh9zpdsf1rm1";
   };
 
   doCheck = false; # something about yajl
