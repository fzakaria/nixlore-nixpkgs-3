From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.raylib: 6.0.1.0 -> 6.2.0.0
Date: Mon, 02 Nov 2026 15:02:50 +0000
Message-ID: <582269.patch.b7156d056a8d@nixpkgs.nixlore.dev>
In-Reply-To: <582269@nixpkgs.nixlore.dev>
References: <582269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582269/commits/b7156d056a8d7adb48a1e46ab6a55c4ad653c283
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/raylib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/raylib/default.nix b/pkgs/development/python-modules/raylib/default.nix
index 8ff9fd08e3d4..8b99bb2db2de 100644
--- a/pkgs/development/python-modules/raylib/default.nix
+++ b/pkgs/development/python-modules/raylib/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "raylib";
-  version = "6.0.1.0";
+  version = "6.2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "electronstudio";
     repo = "raylib-python-cffi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9eN3H62gYDloMHbJbTFiO3acif3GJuTkk4CWltzBOXg=";
+    hash = "sha256-amKtwk2TnIjYLzn0hE+sSQ/4lY90A5b5EU4h7chYbzI=";
   };
 
   build-system = [ setuptools ];
