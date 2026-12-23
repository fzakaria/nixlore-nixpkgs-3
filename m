From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] interactive-html-bom-inti-cmnb: 2.11.2-1 -> 2.13.0-1
Date: Wed, 23 Dec 2026 11:10:08 +0000
Message-ID: <606354.patch.ce661034e393@nixpkgs.nixlore.dev>
In-Reply-To: <606354@nixpkgs.nixlore.dev>
References: <606354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606354/commits/ce661034e393f2bae13f3198a49c14220ffde11e
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/INTI-CMNB/InteractiveHtmlBom/releases/tag/v2.13.0-1
Diff: https://github.com/INTI-CMNB/InteractiveHtmlBom/compare/v2.11.2-1...v2.13.0-1

Signed-off-by: Ryan Omasta <git@ryand.ca>
---
 pkgs/by-name/in/interactive-html-bom-inti-cmnb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/interactive-html-bom-inti-cmnb/package.nix b/pkgs/by-name/in/interactive-html-bom-inti-cmnb/package.nix
index 51f00892dd31..7dc11cf65222 100644
--- a/pkgs/by-name/in/interactive-html-bom-inti-cmnb/package.nix
+++ b/pkgs/by-name/in/interactive-html-bom-inti-cmnb/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "interactive-html-bom-inti-cmnb";
-  version = "2.11.2-1";
+  version = "2.13.0-1";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "INTI-CMNB";
     repo = "InteractiveHtmlBom";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tz63YBAihjbV+5sDgHS1AYR95pp2OGHcRNiUsFublLA=";
+    hash = "sha256-MUjmLdIFnklypIO75viH6Btb6o5x48VwLjCOFkGN0cA=";
   };
 
   build-system = with python3Packages; [ setuptools ];
