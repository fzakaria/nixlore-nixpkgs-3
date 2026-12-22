From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/23] python3Packages.langchain-openai: 1.8.0 -> 1.8.11
Date: Tue, 22 Dec 2026 23:11:38 +0000
Message-ID: <606194.patch.9c82d7c6e570@nixpkgs.nixlore.dev>
In-Reply-To: <606194@nixpkgs.nixlore.dev>
References: <606194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606194/commits/9c82d7c6e570d0ea812a5c68d9b3d1629a513c30
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222231138.R8EkHargoKe1KNcMjGb_VNkEHBAGcYv8PP5FUi2mVkA@z>

---
 pkgs/development/python-modules/langchain-openai/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-openai/default.nix b/pkgs/development/python-modules/langchain-openai/default.nix
index 267b13383152..8949587febc5 100644
--- a/pkgs/development/python-modules/langchain-openai/default.nix
+++ b/pkgs/development/python-modules/langchain-openai/default.nix
@@ -33,14 +33,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "langchain-openai";
-  version = "1.8.0";
+  version = "1.8.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-openai==${finalAttrs.version}";
-    hash = "sha256-Vt7vzMlL/Iel79ZWEVtqQsPmOA7HpcWa/VdY6mgmdwo=";
+    hash = "sha256-YgSBE/0GSeI7fCEbKIpj4mLNYfFstBVfgCleV2YTh9o=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/libs/partners/openai";
