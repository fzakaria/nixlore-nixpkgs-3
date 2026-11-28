From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arxiv-latex-cleaner: 1.0.12 -> 1.4.4
Date: Sat, 28 Nov 2026 23:30:27 +0000
Message-ID: <594785.patch.5f4308d697cd@nixpkgs.nixlore.dev>
In-Reply-To: <594785@nixpkgs.nixlore.dev>
References: <594785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594785/commits/5f4308d697cdaabc47702df5018f5f42e293db5a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arxiv-latex-cleaner/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/arxiv-latex-cleaner/package.nix b/pkgs/by-name/ar/arxiv-latex-cleaner/package.nix
index 5daf3275ca7f..6ab85e68dc63 100644
--- a/pkgs/by-name/ar/arxiv-latex-cleaner/package.nix
+++ b/pkgs/by-name/ar/arxiv-latex-cleaner/package.nix
@@ -6,14 +6,14 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "arxiv-latex-cleaner";
-  version = "1.0.12";
+  version = "1.4.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "google-research";
     repo = "arxiv-latex-cleaner";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TWY6glxxvlBPEzdyyWxfOEcrV6wk9BKlj+ipCe7Ww7M=";
+    hash = "sha256-R9H/3LsxNvJpbwxe8IoNAR5fr+2rm2DJugJpmeG1spU=";
   };
 
   build-system = with python3Packages; [
