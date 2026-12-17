From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-html-languageserver: 1.149.0 -> 1.151.0
Date: Thu, 17 Dec 2026 00:19:02 +0000
Message-ID: <603460.patch.a77ba4aabf36@nixpkgs.nixlore.dev>
In-Reply-To: <603460@nixpkgs.nixlore.dev>
References: <603460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603460/commits/a77ba4aabf36b7045831108e685801b60ca408e1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vs/vscode-html-languageserver/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vs/vscode-html-languageserver/package.nix b/pkgs/by-name/vs/vscode-html-languageserver/package.nix
index c1fff3f47e7b..7fec5941f9fa 100644
--- a/pkgs/by-name/vs/vscode-html-languageserver/package.nix
+++ b/pkgs/by-name/vs/vscode-html-languageserver/package.nix
@@ -19,13 +19,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "vscode-html-languageserver";
-  version = "1.149.0";
+  version = "1.151.0";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "vscode";
     tag = finalAttrs.version;
-    hash = "sha256-tike1fwusHJ6NMpcrMZwekfKCDeZqiIUW5HMoZYffGM=";
+    hash = "sha256-qoab07xOqJYPA8OUUTD8/nuc67XXk2rbUr5X48epXbE=";
   };
 
   # pnpm installs the workspace root's dependencies even with `--filter`
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 5;
-    hash = "sha256-l8E3WHs44BDKU27Jw1INUNer86gEgFSlc8PYrXJWA2U=";
+    hash = "sha256-wdEQfZtKmWWpmIg69/QSmjgI8mmzfHgemrEwxXn8WCA=";
   };
 
   __structuredAttrs = true;
