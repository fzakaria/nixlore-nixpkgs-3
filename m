From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.crewai-core: 1.15.52 -> 1.15.54
Date: Sun, 20 Dec 2026 11:22:39 +0000
Message-ID: <605033.patch.8ab03e691cb9@nixpkgs.nixlore.dev>
In-Reply-To: <605033@nixpkgs.nixlore.dev>
References: <605033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605033/commits/8ab03e691cb98e2017a624af94e76af47e4c0f23
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/crewai-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/crewai-core/default.nix b/pkgs/development/python-modules/crewai-core/default.nix
index a720ea79d41e..b5759b7e7fce 100644
--- a/pkgs/development/python-modules/crewai-core/default.nix
+++ b/pkgs/development/python-modules/crewai-core/default.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "crewai-core";
-  version = "1.15.52";
+  version = "1.15.54";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "crewAIInc";
     repo = "crewAI";
     tag = finalAttrs.version;
-    hash = "sha256-lyG3w2nvFkMFccnKIC+hprQ3gcxDcNxhE3nbd3HFgDk=";
+    hash = "sha256-X71zxaEJn+b2eWW3EQWHgeeUce4SxNyiMT/0/Y1OXBo=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/lib/crewai-core";
