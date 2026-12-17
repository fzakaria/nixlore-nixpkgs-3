From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastcore: 2.3.20 -> 2.3.24
Date: Thu, 17 Dec 2026 07:31:42 +0000
Message-ID: <603548.patch.b48242f627a6@nixpkgs.nixlore.dev>
In-Reply-To: <603548@nixpkgs.nixlore.dev>
References: <603548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603548/commits/b48242f627a617a5a312ca1a66e5e8bd531f931a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AnswerDotAI/fastcore/compare/2.3.20...2.3.24

Changelog: https://github.com/AnswerDotAI/fastcore/blob/2.3.24/CHANGELOG.md
---
 pkgs/development/python-modules/fastcore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastcore/default.nix b/pkgs/development/python-modules/fastcore/default.nix
index 8109016f1312..17efb4abeb5c 100644
--- a/pkgs/development/python-modules/fastcore/default.nix
+++ b/pkgs/development/python-modules/fastcore/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fastcore";
-  version = "2.3.20";
+  version = "2.3.24";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AnswerDotAI";
     repo = "fastcore";
     tag = finalAttrs.version;
-    hash = "sha256-/mbQzEGfKfRQ0iPcozE3R29h8bJo47utWljN7hWuJX4=";
+    hash = "sha256-KS0kp3KOy9AFa6ggjOv3zdBvOTMudqalyioUDuV+wJY=";
   };
 
   build-system = [ setuptools ];
