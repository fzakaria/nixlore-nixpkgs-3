From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llm-anthropic: 0.31 -> 0.32
Date: Thu, 24 Dec 2026 10:09:45 +0000
Message-ID: <606837.patch.7f27a62d426b@nixpkgs.nixlore.dev>
In-Reply-To: <606837@nixpkgs.nixlore.dev>
References: <606837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606837/commits/7f27a62d426b0b643a9613548c9c8a30159ba556
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/llm-anthropic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llm-anthropic/default.nix b/pkgs/development/python-modules/llm-anthropic/default.nix
index a7cca7f96887..659985430dae 100644
--- a/pkgs/development/python-modules/llm-anthropic/default.nix
+++ b/pkgs/development/python-modules/llm-anthropic/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "llm-anthropic";
-  version = "0.31";
+  version = "0.32";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "simonw";
     repo = "llm-anthropic";
     tag = finalAttrs.version;
-    hash = "sha256-ELp5wsrCKfMA2YAdm6L5o380HNcjSq2OSxUIxeyMcWE=";
+    hash = "sha256-yT2cv5iSd7ShuQDzp1INLpI9/AInTy4ivktCXnJeGVQ=";
   };
 
   build-system = [
