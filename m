From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mistralai-vibe-harness: 0.1.55 -> 0.1.56
Date: Sat, 02 Jan 2027 03:08:07 +0000
Message-ID: <610405.patch.e4a460092dca@nixpkgs.nixlore.dev>
In-Reply-To: <610405@nixpkgs.nixlore.dev>
References: <610405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610405/commits/e4a460092dcaefb537ac23a98600244da6330b62
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mistralai-vibe-harness/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mistralai-vibe-harness/default.nix b/pkgs/development/python-modules/mistralai-vibe-harness/default.nix
index 018d6e61ac0e..53f3d20a7655 100644
--- a/pkgs/development/python-modules/mistralai-vibe-harness/default.nix
+++ b/pkgs/development/python-modules/mistralai-vibe-harness/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mistralai-vibe-harness";
-  version = "0.1.55";
+  version = "0.1.56";
   pyproject = true;
 
   # The source lives in a private monorepo, only the sdist is published
   src = fetchPypi {
     pname = "mistralai_vibe_harness";
     inherit (finalAttrs) version;
-    hash = "sha256-5xJJIj4TPx/i/FtgFX9ThqZ7N2uhMi/Em6nmdlN9rwg=";
+    hash = "sha256-TCZyS9hPnAKAGXB38AHNgj8JUW5Byz4yZktnyI9vA2U=";
   };
 
   cargoRoot = "harness/core";
