From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] salt: 3008.6 -> 3008.7
Date: Sun, 27 Dec 2026 20:39:57 +0000
Message-ID: <608209.patch.5edef497a0c6@nixpkgs.nixlore.dev>
In-Reply-To: <608209@nixpkgs.nixlore.dev>
References: <608209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608209/commits/5edef497a0c609e8595c152bc2934647b9fcd073
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4ba89901d7aaaa136173e007a1c0a46c58020326)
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
