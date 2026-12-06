From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.unsloth-zoo: 2026.11.12 -> 2026.12.14
Date: Sun, 06 Dec 2026 13:02:04 +0000
Message-ID: <598302.patch.667d669efe48@nixpkgs.nixlore.dev>
In-Reply-To: <598302@nixpkgs.nixlore.dev>
References: <598302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598302/commits/667d669efe48474463523feba664d7d927321e7b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/unsloth-zoo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/unsloth-zoo/default.nix b/pkgs/development/python-modules/unsloth-zoo/default.nix
index db5c8fb7bef4..dd7505b39c56 100644
--- a/pkgs/development/python-modules/unsloth-zoo/default.nix
+++ b/pkgs/development/python-modules/unsloth-zoo/default.nix
@@ -42,14 +42,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "unsloth-zoo";
-  version = "2026.11.12";
+  version = "2026.12.14";
   pyproject = true;
 
   # no tags on GitHub
   src = fetchPypi {
     pname = "unsloth_zoo";
     inherit (finalAttrs) version;
-    hash = "sha256-GPDfzO9q/sQETMRA4orRPlvqOOhtX5Q3pxhUG4OMEDc=";
+    hash = "sha256-gl5TlZ5TN5i+fF8ByNU+XPwSY8MA0IGxytxr0dBdm1Q=";
   };
 
   postPatch = ''
