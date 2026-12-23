From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fasttransport: 0.0.7 -> 0.0.9
Date: Wed, 23 Dec 2026 20:35:33 +0000
Message-ID: <606626.patch.040b71a273d8@nixpkgs.nixlore.dev>
In-Reply-To: <606626@nixpkgs.nixlore.dev>
References: <606626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606626/commits/040b71a273d8f31339609a631a44d925570301e9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AnswerDotAI/fasttransport/compare/0.0.7...0.0.9

Changelog: https://github.com/AnswerDotAI/fasttransport/blob/refs/tags/0.0.9/CHANGELOG.md
---
 pkgs/development/python-modules/fasttransport/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fasttransport/default.nix b/pkgs/development/python-modules/fasttransport/default.nix
index e2cab2f94d04..de2bbc809766 100644
--- a/pkgs/development/python-modules/fasttransport/default.nix
+++ b/pkgs/development/python-modules/fasttransport/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fasttransport";
-  version = "0.0.7";
+  version = "0.0.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AnswerDotAI";
     repo = "fasttransport";
     tag = finalAttrs.version;
-    hash = "sha256-F/BwXpH8Mfv3ctYMaC9TX2GZSa7pUfFVqASP8o8D+rc=";
+    hash = "sha256-NrijyZpQxv3k28au79DjZBG7z2qAAfMVlnwueQx5rng=";
   };
 
   build-system = [
