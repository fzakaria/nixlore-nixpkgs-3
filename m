From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] python3Packages.fastcore: 2.3.24 -> 2.3.27
Date: Sun, 11 Jan 2026 05:18:25 +0000
Message-ID: <478929.patch.3227268faceb@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/3227268faceb753e9bdbd8e3b2fbb871bb21ed04
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastcore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastcore/default.nix b/pkgs/development/python-modules/fastcore/default.nix
index 17efb4abeb5c..ae61eb19f5cb 100644
--- a/pkgs/development/python-modules/fastcore/default.nix
+++ b/pkgs/development/python-modules/fastcore/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fastcore";
-  version = "2.3.24";
+  version = "2.3.27";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AnswerDotAI";
     repo = "fastcore";
     tag = finalAttrs.version;
-    hash = "sha256-KS0kp3KOy9AFa6ggjOv3zdBvOTMudqalyioUDuV+wJY=";
+    hash = "sha256-ITAK0ShZRMhD/Sa+CoD0Gzq86ZMl47NR05z1Pj/7ODg=";
   };
 
   build-system = [ setuptools ];
