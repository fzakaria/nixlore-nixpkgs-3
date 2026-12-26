From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.enaml: 0.19.0 -> 0.20.0
Date: Sat, 26 Dec 2026 06:17:14 +0000
Message-ID: <607533.patch.ea3a0d99dd2a@nixpkgs.nixlore.dev>
In-Reply-To: <607533@nixpkgs.nixlore.dev>
References: <607533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607533/commits/ea3a0d99dd2a63701d3f86eb38cc636be647f187
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/enaml/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/enaml/default.nix b/pkgs/development/python-modules/enaml/default.nix
index 929e242165f7..4fb351cee1f1 100644
--- a/pkgs/development/python-modules/enaml/default.nix
+++ b/pkgs/development/python-modules/enaml/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "enaml";
-  version = "0.19.0";
+  version = "0.20.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nucleic";
     repo = "enaml";
     tag = version;
-    hash = "sha256-gsNJSK9QcavsiRx2n/S2bbf9ZVsqJXxBiUyBWVIZzj8=";
+    hash = "sha256-Uh4u2MSscMFNuMcQjB8mA/fvjG+6aByXOG5oW2pCVD0=";
   };
 
   nativeBuildInputs = [
