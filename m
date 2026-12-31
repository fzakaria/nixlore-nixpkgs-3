From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.fastspec: 0.2.17 -> 0.2.21
Date: Thu, 31 Dec 2026 14:59:37 +0000
Message-ID: <609855.patch.0d364b59b719@nixpkgs.nixlore.dev>
In-Reply-To: <609855@nixpkgs.nixlore.dev>
References: <609855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609855/commits/0d364b59b719620a17eaed827f2162222c09759b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AnswerDotAI/fastspec/compare/0.2.17...0.2.21

Changelog: https://github.com/AnswerDotAI/fastspec/blob/refs/tags/0.2.21/CHANGELOG.md
---
 pkgs/development/python-modules/fastspec/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastspec/default.nix b/pkgs/development/python-modules/fastspec/default.nix
index 1adb2391a825..b57a35ef70a5 100644
--- a/pkgs/development/python-modules/fastspec/default.nix
+++ b/pkgs/development/python-modules/fastspec/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fastspec";
-  version = "0.2.17";
+  version = "0.2.21";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AnswerDotAI";
     repo = "fastspec";
     tag = finalAttrs.version;
-    hash = "sha256-zOOykCBVT04x8HnJe+OzjrOPzmTLpiRQ9kAOJd6YRFc=";
+    hash = "sha256-4IKeipfvOQwLASbaFjTdkURIpLfZPFWrNGE3qVwod6Y=";
   };
 
   build-system = [ setuptools ];
