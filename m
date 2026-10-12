From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typos-lsp: 0.1.56 -> 0.1.59
Date: Mon, 12 Oct 2026 11:38:38 +0000
Message-ID: <573160.patch.0242da08c35f@nixpkgs.nixlore.dev>
In-Reply-To: <573160@nixpkgs.nixlore.dev>
References: <573160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573160/commits/0242da08c35f00eb2e34f8161d93e1734b03ac1c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typos-lsp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ty/typos-lsp/package.nix b/pkgs/by-name/ty/typos-lsp/package.nix
index 57c98e27fb6e..6927eab98d28 100644
--- a/pkgs/by-name/ty/typos-lsp/package.nix
+++ b/pkgs/by-name/ty/typos-lsp/package.nix
@@ -7,16 +7,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "typos-lsp";
   # Please update the corresponding VSCode extension too.
   # See pkgs/applications/editors/vscode/extensions/tekumara.typos-vscode/default.nix
-  version = "0.1.56";
+  version = "0.1.59";
 
   src = fetchFromGitHub {
     owner = "tekumara";
     repo = "typos-lsp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FZoqYacc6ZkVtcN5lStEXEJxEicXXo1tnpYCBPAFzQQ=";
+    hash = "sha256-y/oXhgfX/D5qkxXg93PnR1d2D1CtuhOflyq3EZ59RCw=";
   };
 
-  cargoHash = "sha256-zXafwVK9RgUbH8iJ8kR3+AWoH7WM1TrCe1jaXhiCWHA=";
+  cargoHash = "sha256-nObOOQjD9ZcrIZA4B+yLeDIN6S6j+xrNUDZYu34dc0c=";
 
   # fix for compilation on aarch64
   # see https://github.com/NixOS/nixpkgs/issues/145726
