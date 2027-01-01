From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiohue: 4.9.5 -> 4.9.6
Date: Fri, 01 Jan 2027 15:37:27 +0000
Message-ID: <610193.patch.3aa441b6e847@nixpkgs.nixlore.dev>
In-Reply-To: <610193@nixpkgs.nixlore.dev>
References: <610193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610193/commits/3aa441b6e847cd46eeaf9e0ec001e1f1bb40272c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant-libs/aiohue/compare/4.9.5...4.9.6

Changelog: https://github.com/home-assistant-libs/aiohue/releases/tag/4.9.6
---
 pkgs/development/python-modules/aiohue/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiohue/default.nix b/pkgs/development/python-modules/aiohue/default.nix
index 468ccffd62e9..cd5aea5c3916 100644
--- a/pkgs/development/python-modules/aiohue/default.nix
+++ b/pkgs/development/python-modules/aiohue/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiohue";
-  version = "4.9.5";
+  version = "4.9.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "aiohue";
     tag = finalAttrs.version;
-    hash = "sha256-GFxSCJNdRJcazkTpS2GtyckDMyRtXNGAXF27IK5mpS0=";
+    hash = "sha256-ELA4Tcf4bksoizg/wyVkQLLITTfR8lg+zHylqoZ9KUY=";
   };
 
   postPatch = ''
