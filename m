From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.swh-core: 5.1.2 -> 5.2.0
Date: Wed, 23 Dec 2026 08:06:41 +0000
Message-ID: <606312.patch.c58a3c21df8d@nixpkgs.nixlore.dev>
In-Reply-To: <606312@nixpkgs.nixlore.dev>
References: <606312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606312/commits/c58a3c21df8dfd34efa2abcd35cecded4799a68b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/swh-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/swh-core/default.nix b/pkgs/development/python-modules/swh-core/default.nix
index ce6ee97d8682..37584f3fe61e 100644
--- a/pkgs/development/python-modules/swh-core/default.nix
+++ b/pkgs/development/python-modules/swh-core/default.nix
@@ -52,7 +52,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "swh-core";
-  version = "5.1.2";
+  version = "5.2.0";
   pyproject = true;
 
   src = fetchFromGitLab {
@@ -61,7 +61,7 @@ buildPythonPackage (finalAttrs: {
     owner = "devel";
     repo = "swh-core";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Gpp3EU2fM6a5kB/LZ6yBTwZ9qticWlsVqydkmWJEI8U=";
+    hash = "sha256-QOzfyIhU3a6A5TFbLYaOEI4da83YPRCtN4kXDAoVn8w=";
   };
 
   build-system = [
