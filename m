From: "Cursor Agent" <cursoragent@cursor.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/19] slepc: 3.25.2 -> 3.26.1
Date: Tue, 22 Dec 2026 14:24:15 +0000
Message-ID: <605994.patch.ed2014aba947@nixpkgs.nixlore.dev>
In-Reply-To: <605994@nixpkgs.nixlore.dev>
References: <605994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605994/commits/ed2014aba947714e7be3b7679ccb3fa59ccde393
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222142415.T62nkrb8Ycrxg69A_z-_LKFStWc3OYCyu2WxxEDGOeA@z>

Diff: https://gitlab.com/slepc/slepc/-/compare/v3.25.2...v3.26.1
Changelog: https://slepc.upv.es/release/documentation/changes.htm
Assisted-by: Antigravity (Gemini 4 Neon)
Co-authored-by: qbisicwate <qbisicwate@gmail.com>
---
 pkgs/by-name/sl/slepc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sl/slepc/package.nix b/pkgs/by-name/sl/slepc/package.nix
index 01862b9861ba..00d828694777 100644
--- a/pkgs/by-name/sl/slepc/package.nix
+++ b/pkgs/by-name/sl/slepc/package.nix
@@ -21,13 +21,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "slepc";
-  version = "3.25.2";
+  version = "3.26.1";
 
   src = fetchFromGitLab {
     owner = "slepc";
     repo = "slepc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iy64UXRoSD73ScC8L9NJPS5w5eOVhE4l1T4p1PrqX5w=";
+    hash = "sha256-7lTd8UjdQXfgeZv1hRNgxvAR0Icmf4JkoAX6Dm0vnjI=";
   };
 
   postPatch = ''
