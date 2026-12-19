From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.perplexityai: 0.51.0 -> 0.51.1
Date: Sat, 19 Dec 2026 12:08:04 +0000
Message-ID: <604621.patch.564e3bd1f523@nixpkgs.nixlore.dev>
In-Reply-To: <604621@nixpkgs.nixlore.dev>
References: <604621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604621/commits/564e3bd1f523e6dcacf0dc20f4bbcac9bf239b93
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/perplexityai/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/perplexityai/default.nix b/pkgs/development/python-modules/perplexityai/default.nix
index 4f699a248214..7937c592d957 100644
--- a/pkgs/development/python-modules/perplexityai/default.nix
+++ b/pkgs/development/python-modules/perplexityai/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "perplexityai";
-  version = "0.51.0";
+  version = "0.51.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "perplexityai";
     repo = "perplexity-py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-44HryZMoR52hHFQi/qIZuXL+C7Tn88SATsE7Be52Vp4=";
+    hash = "sha256-YXHgBrE0q3korYTq/VSc/j0SFAHsXA3PgxCmEj9RBQo=";
   };
 
   # The license classifier conflicts with the SPDX license expression
