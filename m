From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caelestia-cli: 1.1.3 -> 1.1.4
Date: Mon, 14 Dec 2026 12:42:40 +0000
Message-ID: <602308.patch.b3bfd3f6b0e8@nixpkgs.nixlore.dev>
In-Reply-To: <602308@nixpkgs.nixlore.dev>
References: <602308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602308/commits/b3bfd3f6b0e848e2d4f7cd54397d0341f3de435f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/caelestia-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/caelestia-cli/package.nix b/pkgs/by-name/ca/caelestia-cli/package.nix
index fa1810660d0c..f2856c0a08e1 100644
--- a/pkgs/by-name/ca/caelestia-cli/package.nix
+++ b/pkgs/by-name/ca/caelestia-cli/package.nix
@@ -19,13 +19,13 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "caelestia-cli";
-  version = "1.1.3";
+  version = "1.1.4";
 
   src = fetchFromGitHub {
     owner = "caelestia-dots";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-71nGzEgBK7lZVjjKC9h1zmVlloZOmSlzn0Q4VoYo6gI=";
+    hash = "sha256-kKM3yOAiXTxWRsEcG7+XkmeN+wdeqclTpy3ceZpF8ME=";
   };
 
   pyproject = true;
