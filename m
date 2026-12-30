From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiovodafone: 3.3.15 -> 3.3.16
Date: Wed, 30 Dec 2026 13:41:29 +0000
Message-ID: <609434.patch.4df25b2d417b@nixpkgs.nixlore.dev>
In-Reply-To: <609434@nixpkgs.nixlore.dev>
References: <609434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609434/commits/4df25b2d417b0056bdda880273a5c7301eb471da
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiovodafone/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiovodafone/default.nix b/pkgs/development/python-modules/aiovodafone/default.nix
index 89fceb7635f8..b3bcd79a4eb7 100644
--- a/pkgs/development/python-modules/aiovodafone/default.nix
+++ b/pkgs/development/python-modules/aiovodafone/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiovodafone";
-  version = "3.3.15";
+  version = "3.3.16";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "chemelli74";
     repo = "aiovodafone";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-v0rwYm2QI+JvXT7jtNsSod6BFLGKJFrtPCj41iVD0pk=";
+    hash = "sha256-usCHepKcg8UvGVbD+SZY4imQkgR3/A4hmmjo/w+zFjI=";
   };
 
   postPatch = ''
