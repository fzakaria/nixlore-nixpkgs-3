From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyportainer: 1.1.1 -> 1.1.2
Date: Wed, 30 Dec 2026 19:22:18 +0000
Message-ID: <609540.patch.cc2a6b5b5383@nixpkgs.nixlore.dev>
In-Reply-To: <609540@nixpkgs.nixlore.dev>
References: <609540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609540/commits/cc2a6b5b5383f3b09bec9427b62e8798c8df6c2e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyportainer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyportainer/default.nix b/pkgs/development/python-modules/pyportainer/default.nix
index 5f1f79113777..9c2eac43acdf 100644
--- a/pkgs/development/python-modules/pyportainer/default.nix
+++ b/pkgs/development/python-modules/pyportainer/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyportainer";
-  version = "1.1.1";
+  version = "1.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "erwindouna";
     repo = "pyportainer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qTPjuZYcxu7ZQ7PtagMmfsnCPqQjuA5jLqOFLjrFdkw=";
+    hash = "sha256-H4zSSgfkwyNXA6RLaIAXyDBxNPMPcuGaxtkr+VWtKSY=";
   };
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
