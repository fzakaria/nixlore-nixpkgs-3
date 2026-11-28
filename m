From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arxiv-latex-cleaner: 1.0.12 -> 1.4.5
Date: Sat, 28 Nov 2026 23:30:27 +0000
Message-ID: <594785.patch.7c6e15edbb89@nixpkgs.nixlore.dev>
In-Reply-To: <594785@nixpkgs.nixlore.dev>
References: <594785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594785/commits/7c6e15edbb892396e0603e8c8329df8e1ddcdd0c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arxiv-latex-cleaner/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/arxiv-latex-cleaner/package.nix b/pkgs/by-name/ar/arxiv-latex-cleaner/package.nix
index 5daf3275ca7f..6356645df3de 100644
--- a/pkgs/by-name/ar/arxiv-latex-cleaner/package.nix
+++ b/pkgs/by-name/ar/arxiv-latex-cleaner/package.nix
@@ -6,14 +6,14 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "arxiv-latex-cleaner";
-  version = "1.0.12";
+  version = "1.4.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "google-research";
     repo = "arxiv-latex-cleaner";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TWY6glxxvlBPEzdyyWxfOEcrV6wk9BKlj+ipCe7Ww7M=";
+    hash = "sha256-n8URwG2nFE9f5M6Q43zaiwRCBmI8K1+cA7EnokZdJP8=";
   };
 
   build-system = with python3Packages; [
