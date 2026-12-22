From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-css-languageserver: 1.150.0 -> 1.151.1
Date: Tue, 22 Dec 2026 18:46:45 +0000
Message-ID: <606058.patch.91567af5508a@nixpkgs.nixlore.dev>
In-Reply-To: <606058@nixpkgs.nixlore.dev>
References: <606058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606058/commits/91567af5508a776046ca449f255701574c7bd972
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vs/vscode-css-languageserver/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vs/vscode-css-languageserver/package.nix b/pkgs/by-name/vs/vscode-css-languageserver/package.nix
index 006482caa4d8..361779aaafc6 100644
--- a/pkgs/by-name/vs/vscode-css-languageserver/package.nix
+++ b/pkgs/by-name/vs/vscode-css-languageserver/package.nix
@@ -19,13 +19,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "vscode-css-languageserver";
-  version = "1.150.0";
+  version = "1.151.1";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "vscode";
     tag = finalAttrs.version;
-    hash = "sha256-4xBcPCsfiEbNkWK6HN7JZAHzBeBy4cM5fKE4D3Forxw=";
+    hash = "sha256-dZ2EQqYCRFInpN/PFLYSmT/YiWDlRf1DyKDvpWCQXBQ=";
   };
 
   # pnpm installs the workspace root's dependencies even with `--filter`
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 5;
-    hash = "sha256-WhAHc7jxkiNtPiEvJZ0wTjvcUfyFcGFBaYbNjNJBBP4=";
+    hash = "sha256-UDRaotKrR8i+q2cVviDFZU1WS12l2+Wn4QakPlKZjTE=";
   };
 
   __structuredAttrs = true;
