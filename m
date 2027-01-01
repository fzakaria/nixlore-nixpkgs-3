From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pywmspro: 0.4.2 -> 0.5.1
Date: Fri, 01 Jan 2027 07:28:26 +0000
Message-ID: <610067.patch.becbead2a48b@nixpkgs.nixlore.dev>
In-Reply-To: <610067@nixpkgs.nixlore.dev>
References: <610067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610067/commits/becbead2a48b47a61921ffc684604e1e32aaf0ad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pywmspro/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pywmspro/default.nix b/pkgs/development/python-modules/pywmspro/default.nix
index 5b10d2b01d29..56602e2c633d 100644
--- a/pkgs/development/python-modules/pywmspro/default.nix
+++ b/pkgs/development/python-modules/pywmspro/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pywmspro";
-  version = "0.4.2";
+  version = "0.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mback2k";
     repo = "pywmspro";
     tag = finalAttrs.version;
-    hash = "sha256-V23YvQ2J+Jj0FFhB0Z4h3vwl8Uz5TOX0/T6qox7pj+0=";
+    hash = "sha256-YWUuIBPWb0HE4W/2Y1AXjHjPMvk9+aMTlzfsdCrfMnM=";
   };
 
   build-system = [
