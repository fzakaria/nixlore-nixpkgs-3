From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pykodi: 0.5.0 -> 0.8.0
Date: Sun, 15 Nov 2026 03:31:49 +0000
Message-ID: <588457.patch.81915a00e520@nixpkgs.nixlore.dev>
In-Reply-To: <588457@nixpkgs.nixlore.dev>
References: <588457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588457/commits/81915a00e5201d8cecc64ef2458cd299bfcb835e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pykodi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pykodi/default.nix b/pkgs/development/python-modules/pykodi/default.nix
index cfc447d5dabe..b012ea5ce33d 100644
--- a/pkgs/development/python-modules/pykodi/default.nix
+++ b/pkgs/development/python-modules/pykodi/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage rec {
   pname = "pykodi";
-  version = "0.5.0";
+  version = "0.8.0";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-zz0vR29nVeAXAoih0QBHv/S/9WezBLJCR+iw9+Iki5A=";
+    hash = "sha256-Gz0sz8bJucv78+nDEphbdTGXhQEDeTgza9gDJJw6B9w=";
   };
 
   propagatedBuildInputs = [
