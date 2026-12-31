From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.perplexityai: 0.51.1 -> 0.52.0
Date: Thu, 31 Dec 2026 20:29:23 +0000
Message-ID: <609939.patch.6dc3e3d64a0a@nixpkgs.nixlore.dev>
In-Reply-To: <609939@nixpkgs.nixlore.dev>
References: <609939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609939/commits/6dc3e3d64a0ac91654120e07b1390fb9fd8f2c6a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/perplexityai/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/perplexityai/default.nix b/pkgs/development/python-modules/perplexityai/default.nix
index 7937c592d957..314a40e34007 100644
--- a/pkgs/development/python-modules/perplexityai/default.nix
+++ b/pkgs/development/python-modules/perplexityai/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "perplexityai";
-  version = "0.51.1";
+  version = "0.52.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "perplexityai";
     repo = "perplexity-py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YXHgBrE0q3korYTq/VSc/j0SFAHsXA3PgxCmEj9RBQo=";
+    hash = "sha256-8vDToeCjVOubREdmK5BuSH4OPEkcCdevA5SAzk3T0gw=";
   };
 
   # The license classifier conflicts with the SPDX license expression
