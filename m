From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.anthropic.claude-code: 2.1.345 -> 2.1.346
Date: Mon, 14 Dec 2026 06:41:07 +0000
Message-ID: <602219.patch.957243c85c69@nixpkgs.nixlore.dev>
In-Reply-To: <602219@nixpkgs.nixlore.dev>
References: <602219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602219/commits/957243c85c69b2b1dbc24fbfaed3edd857eb313b
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../vscode/extensions/anthropic.claude-code/default.nix   | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
index f481f0eb7064..fc51972949fd 100644
--- a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
@@ -21,22 +21,22 @@ vscode-utils.buildVscodeMarketplaceExtension (finalAttrs: {
       sources = {
         "x86_64-linux" = {
           arch = "linux-x64";
-          hash = "sha256-sTLLoe9u+8qYo+ZRyEHC6M4/hP6XGXnlh8LGeb8vkeM=";
+          hash = "sha256-xyIdYdFVsCS+A4Ex91P7jfL/YG8cQIG90iTpl4xKbAM=";
         };
         "aarch64-linux" = {
           arch = "linux-arm64";
-          hash = "sha256-PyKwx3QIZuXj4y/ErBto9Ge+DCzA9WhrW2N2X/TQrps=";
+          hash = "sha256-k01nIGxkxx8u1irTDgo+ukz7y+xl7umoyZccrWL/qQ4=";
         };
         "aarch64-darwin" = {
           arch = "darwin-arm64";
-          hash = "sha256-XXaYF+0hz+azPiVXoa/IjO2Wr0nHL6FGNUnP+QY/dHU=";
+          hash = "sha256-4wM2vQUEWexhIuScTJ4bfJvu9gusEGVE5HfMIqq52CU=";
         };
       };
     in
     {
       name = "claude-code";
       publisher = "anthropic";
-      version = "2.1.345";
+      version = "2.1.346";
     }
     // sources.${stdenvNoCC.hostPlatform.system}
       or (throw "Unsupported system ${stdenvNoCC.hostPlatform.system}");
