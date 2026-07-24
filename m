From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.glfw: 2.10.0 -> 2.11.1
Date: Fri, 24 Jul 2026 15:11:30 +0000
Message-ID: <545264.patch.fb4df4e2be31@nixpkgs.nixlore.dev>
In-Reply-To: <545264@nixpkgs.nixlore.dev>
References: <545264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545264/commits/fb4df4e2be31a90c7c65d8b852e1da365b582c93
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/glfw/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/glfw/default.nix b/pkgs/development/python-modules/glfw/default.nix
index 5430febe8abc..9da7b0c2e579 100644
--- a/pkgs/development/python-modules/glfw/default.nix
+++ b/pkgs/development/python-modules/glfw/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "glfw";
-  version = "2.10.0";
+  version = "2.11.1";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "FlorianRhiem";
     repo = "pyGLFW";
     tag = "v${version}";
-    hash = "sha256-jZdM/rvPseQUsRv8+P3To2VCrQUiDHqr6XuXEBW0otM=";
+    hash = "sha256-/4vH4vTQg47REJJvWW3K3RodeNZ2dUKAzIXA1kKf8PM=";
   };
 
   # Patch path to GLFW shared object
