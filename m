From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] salt: 3008.5 -> 3008.6
Date: Tue, 15 Dec 2026 15:57:51 +0000
Message-ID: <602828.patch.1ad14bbb82cc@nixpkgs.nixlore.dev>
In-Reply-To: <602828@nixpkgs.nixlore.dev>
References: <602828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602828/commits/1ad14bbb82ccafc5acab6dfc749c8cee8d7a4c8d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c16d7a0a881d3cffe3ed354a0cdaf856db462c64)
---
 pkgs/by-name/sa/salt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sa/salt/package.nix b/pkgs/by-name/sa/salt/package.nix
index 02c84847168b..74be1e09ce6a 100644
--- a/pkgs/by-name/sa/salt/package.nix
+++ b/pkgs/by-name/sa/salt/package.nix
@@ -12,12 +12,12 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "salt";
-  version = "3008.5";
+  version = "3008.6";
   format = "setuptools";
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-Alner9YB14NyHlqo7RBnfYxNbMEvXeF0ma9xWQ1ZMxU=";
+    hash = "sha256-OyYBbzBAPy+c1refZ5g+kIy6iVjn7MocA3/eEpnm8m8=";
   };
 
   patches = [
