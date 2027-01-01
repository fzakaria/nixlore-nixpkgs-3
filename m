From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mobly: 1.13.1 -> 1.14
Date: Fri, 01 Jan 2027 20:37:39 +0000
Message-ID: <610277.patch.a97097f33a7a@nixpkgs.nixlore.dev>
In-Reply-To: <610277@nixpkgs.nixlore.dev>
References: <610277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610277/commits/a97097f33a7a6e344ad941bc82f8874246820641
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6374ac82abfb194cf8189cd732801a449f94a510)
---
 pkgs/development/python-modules/mobly/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mobly/default.nix b/pkgs/development/python-modules/mobly/default.nix
index 73f3a83573c0..ef2b5637fc29 100644
--- a/pkgs/development/python-modules/mobly/default.nix
+++ b/pkgs/development/python-modules/mobly/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "mobly";
-  version = "1.13.1";
+  version = "1.14";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "mobly";
     tag = version;
-    hash = "sha256-J0mP7l2JXZDSuQm5vsLB87zbFK7MmP5xc8T7qDS34M4=";
+    hash = "sha256-INOJpXT2GJZLXs83V0Grq2StqI8ZOAiQwDRX6Wmc4bg=";
   };
 
   build-system = [ setuptools ];
