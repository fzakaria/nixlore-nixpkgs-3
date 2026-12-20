From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.docling-slim: 2.145.0 -> 2.159.1
Date: Sun, 20 Dec 2026 18:31:30 +0000
Message-ID: <605155.patch.0e607690ced6@nixpkgs.nixlore.dev>
In-Reply-To: <605155@nixpkgs.nixlore.dev>
References: <605155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605155/commits/0e607690ced68430814f0c5c2ad2bef20f9ce485
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220183130.fYm97gXyf0z8q3zEPzwnTNGx1vwhl116Av55WExAsic@z>

---
 pkgs/development/python-modules/docling-slim/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/docling-slim/default.nix b/pkgs/development/python-modules/docling-slim/default.nix
index e56538d49a45..f548cf547861 100644
--- a/pkgs/development/python-modules/docling-slim/default.nix
+++ b/pkgs/development/python-modules/docling-slim/default.nix
@@ -104,14 +104,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "docling-slim";
-  version = "2.145.0";
+  version = "2.159.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "docling-project";
     repo = "docling";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yjDXSiu6mgXYP2FcYTkNA62BcFr+IXjVDRLqm1Ebad4=";
+    hash = "sha256-xjl4oS3w3hBgrcZ/VxGwenL9+tf/J8soevC+kSnyAuw=";
   };
 
   build-system = [
