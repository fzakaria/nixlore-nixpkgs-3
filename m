From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.spotipyfree: 1.9.15 -> 1.9.16
Date: Sat, 26 Dec 2026 04:56:03 +0000
Message-ID: <607517.patch.21986c891529@nixpkgs.nixlore.dev>
In-Reply-To: <607517@nixpkgs.nixlore.dev>
References: <607517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607517/commits/21986c891529e66b79ca080ea10a6f844de6010e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/spotipyfree/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/spotipyfree/default.nix b/pkgs/development/python-modules/spotipyfree/default.nix
index c3132e53e662..e08f7a8cbe23 100644
--- a/pkgs/development/python-modules/spotipyfree/default.nix
+++ b/pkgs/development/python-modules/spotipyfree/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "spotipyfree";
-  version = "1.9.15";
+  version = "1.9.16";
   pyproject = true;
 
   # no tags on GitHub
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-WlzufieG0ao1MGjwjw0GvfRqRC4u/MfyFkpTPPjsBoU=";
+    hash = "sha256-cZLh02wL+vNZPFSuzu5HurzBlfwn8erdFDwK4vRWK+A=";
   };
 
   build-system = [ setuptools ];
