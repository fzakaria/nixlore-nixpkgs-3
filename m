From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] python3Packages.fastcore: 2.3.24 -> 2.3.27
Date: Sat, 21 Nov 2026 12:32:11 +0000
Message-ID: <591265.patch.99d3f81853fe@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/99d3f81853fe0afa8aa1ac80e791431246868977
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121123211.oVsfILkiKFDwnCwHc5U6S06bKx1mZCvimua0Jmo8MQw@z>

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
