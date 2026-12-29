From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-html-languageserver: 1.151.0 -> 1.151.1
Date: Tue, 29 Dec 2026 06:00:28 +0000
Message-ID: <608820.patch.dd7e51a913b7@nixpkgs.nixlore.dev>
In-Reply-To: <608820@nixpkgs.nixlore.dev>
References: <608820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608820/commits/dd7e51a913b7f2b3f48f561cff6af6cde9a22f73
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vs/vscode-html-languageserver/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vs/vscode-html-languageserver/package.nix b/pkgs/by-name/vs/vscode-html-languageserver/package.nix
index 7fec5941f9fa..ceb356508f75 100644
--- a/pkgs/by-name/vs/vscode-html-languageserver/package.nix
+++ b/pkgs/by-name/vs/vscode-html-languageserver/package.nix
@@ -19,13 +19,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "vscode-html-languageserver";
-  version = "1.151.0";
+  version = "1.151.1";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "vscode";
     tag = finalAttrs.version;
-    hash = "sha256-qoab07xOqJYPA8OUUTD8/nuc67XXk2rbUr5X48epXbE=";
+    hash = "sha256-dZ2EQqYCRFInpN/PFLYSmT/YiWDlRf1DyKDvpWCQXBQ=";
   };
 
   # pnpm installs the workspace root's dependencies even with `--filter`
