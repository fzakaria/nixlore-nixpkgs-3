From: "Cursor Agent" <cursoragent@cursor.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/19] python3Packages.petsctools: 2026.0 -> 2026.1
Date: Tue, 22 Dec 2026 14:24:24 +0000
Message-ID: <605994.patch.5b4d91646049@nixpkgs.nixlore.dev>
In-Reply-To: <605994@nixpkgs.nixlore.dev>
References: <605994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605994/commits/5b4d9164604909c12878b27e710351d1c3bff998
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222142424.yuFk-w-I_5sMgtKUd21fKqfjJ06s3Qv_dziSODWK0u8@z>

Diff: https://github.com/firedrakeproject/petsctools/compare/2026.0...2026.1
Changelog: https://github.com/firedrakeproject/petsctools/releases/tag/2026.1
Assisted-by: Antigravity (Gemini 4 Neon)
Co-authored-by: qbisicwate <qbisicwate@gmail.com>
---
 pkgs/development/python-modules/petsctools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/petsctools/default.nix b/pkgs/development/python-modules/petsctools/default.nix
index aa6fd9d2c689..c873fd59c73f 100644
--- a/pkgs/development/python-modules/petsctools/default.nix
+++ b/pkgs/development/python-modules/petsctools/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "petsctools";
-  version = "2026.0";
+  version = "2026.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "firedrakeproject";
     repo = "petsctools";
     tag = finalAttrs.version;
-    hash = "sha256-IMDPjhyehOkyifSJ7nOJQbZu21w6Xyyz9fv/WLDpEgQ=";
+    hash = "sha256-XfovdSahXTPRk22w+falRg+7Z+3hqb3Hd8Jsx9zxf/I=";
   };
 
   build-system = [
