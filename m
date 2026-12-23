From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastspec: 0.2.13 -> 0.2.17
Date: Wed, 23 Dec 2026 20:35:44 +0000
Message-ID: <606628.patch.108acfde5e2c@nixpkgs.nixlore.dev>
In-Reply-To: <606628@nixpkgs.nixlore.dev>
References: <606628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606628/commits/108acfde5e2cf8b4003777ae07225cd48fc845d7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AnswerDotAI/fastspec/compare/0.2.13...0.2.17

Changelog: https://github.com/AnswerDotAI/fastspec/blob/refs/tags/0.2.17/CHANGELOG.md
---
 pkgs/development/python-modules/fastspec/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastspec/default.nix b/pkgs/development/python-modules/fastspec/default.nix
index b5c7a17372a0..1adb2391a825 100644
--- a/pkgs/development/python-modules/fastspec/default.nix
+++ b/pkgs/development/python-modules/fastspec/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fastspec";
-  version = "0.2.13";
+  version = "0.2.17";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AnswerDotAI";
     repo = "fastspec";
     tag = finalAttrs.version;
-    hash = "sha256-xh6YjmtgNX7lXRF/MwvPWWINqSXN+40NGz4ru67BxG8=";
+    hash = "sha256-zOOykCBVT04x8HnJe+OzjrOPzmTLpiRQ9kAOJd6YRFc=";
   };
 
   build-system = [ setuptools ];
