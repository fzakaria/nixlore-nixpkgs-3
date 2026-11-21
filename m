From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] vscode-extensions.tekumara.typos-vscode: 0.1.56 -> 0.1.59
Date: Sat, 21 Nov 2026 12:31:29 +0000
Message-ID: <591265.patch.6795f309682e@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/6795f309682ea6eb023a817aee50a9e681da3942
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/tekumara.typos-vscode/default.nix   | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/tekumara.typos-vscode/default.nix b/pkgs/applications/editors/vscode/extensions/tekumara.typos-vscode/default.nix
index f4ea13eb179d..046529d2ac51 100644
--- a/pkgs/applications/editors/vscode/extensions/tekumara.typos-vscode/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/tekumara.typos-vscode/default.nix
@@ -14,15 +14,15 @@ let
     {
       x86_64-linux = {
         arch = "linux-x64";
-        hash = "sha256-hcRjZ+z7gUg0jG12c9k98d+3knGgtW6XRF2tSfQQvOg=";
+        hash = "sha256-5i15hQf4pTe8lQG3Fm0rBMVQ2+V+7ANlMTZ2A1UBbk8=";
       };
       aarch64-linux = {
         arch = "linux-arm64";
-        hash = "sha256-4375B2WsRajVtCewX2ruWDrdgsGlccefcfHDl8X6z9A=";
+        hash = "sha256-qUcssiR0Tkz+l9LUKSQEH2wEKANRBL8WJFDn+FMmh2A=";
       };
       aarch64-darwin = {
         arch = "darwin-arm64";
-        hash = "sha256-3na7btLQRIAb9EtHAHUSbLvdM/j/EJ9z0W5qv0Ysoz4=";
+        hash = "sha256-SY9DY4lr82jWoSVjjTczeAuYV5A5l5YfymcAN5bwyGE=";
       };
     }
     .${system} or (throw "Unsupported system: ${system}");
@@ -34,7 +34,7 @@ vscode-utils.buildVscodeMarketplaceExtension (finalAttrs: {
     # Please update the corresponding binary (typos-lsp)
     # when updating this extension.
     # See pkgs/by-name/ty/typos-lsp/package.nix
-    version = "0.1.56";
+    version = "0.1.59";
     inherit (extInfo) hash arch;
   };
 
