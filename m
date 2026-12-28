From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] salt: 3008.6 -> 3008.7
Date: Mon, 28 Dec 2026 00:54:39 +0000
Message-ID: <608285.patch.4ba89901d7aa@nixpkgs.nixlore.dev>
In-Reply-To: <608285@nixpkgs.nixlore.dev>
References: <608285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608285/commits/4ba89901d7aaaa136173e007a1c0a46c58020326
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/salt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sa/salt/package.nix b/pkgs/by-name/sa/salt/package.nix
index 74be1e09ce6a..963abd385075 100644
--- a/pkgs/by-name/sa/salt/package.nix
+++ b/pkgs/by-name/sa/salt/package.nix
@@ -12,12 +12,12 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "salt";
-  version = "3008.6";
+  version = "3008.7";
   format = "setuptools";
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-OyYBbzBAPy+c1refZ5g+kIy6iVjn7MocA3/eEpnm8m8=";
+    hash = "sha256-yPXcCsXZS2k3CxwO4aSvE8xzu59fQnmdZ9+315VmtWY=";
   };
 
   patches = [
