From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.anthropic.claude-code: 2.1.346 -> 2.1.347
Date: Tue, 15 Dec 2026 06:39:36 +0000
Message-ID: <602652.patch.456fa164c101@nixpkgs.nixlore.dev>
In-Reply-To: <602652@nixpkgs.nixlore.dev>
References: <602652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602652/commits/456fa164c10113e7a3b10bcd9cb22a2aec7835e8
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
index fc51972949fd..187f989ab6bb 100644
--- a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
@@ -21,22 +21,22 @@ vscode-utils.buildVscodeMarketplaceExtension (finalAttrs: {
       sources = {
         "x86_64-linux" = {
           arch = "linux-x64";
-          hash = "sha256-xyIdYdFVsCS+A4Ex91P7jfL/YG8cQIG90iTpl4xKbAM=";
+          hash = "sha256-bLMAflxCbOZ2ekxxMfFb1PIGfAdO7noQTu9RGx7FnU4=";
         };
         "aarch64-linux" = {
           arch = "linux-arm64";
-          hash = "sha256-k01nIGxkxx8u1irTDgo+ukz7y+xl7umoyZccrWL/qQ4=";
+          hash = "sha256-XVL+8ekp3/Ip1OUoAOtVLflcLA1I+qK/t/A4UhCx9p0=";
         };
         "aarch64-darwin" = {
           arch = "darwin-arm64";
-          hash = "sha256-4wM2vQUEWexhIuScTJ4bfJvu9gusEGVE5HfMIqq52CU=";
+          hash = "sha256-ZCVTAI2YMvjJd/u8vI5mX6D7D7Q0m+aRyJusUPu805Y=";
         };
       };
     in
     {
       name = "claude-code";
       publisher = "anthropic";
-      version = "2.1.346";
+      version = "2.1.347";
     }
     // sources.${stdenvNoCC.hostPlatform.system}
       or (throw "Unsupported system ${stdenvNoCC.hostPlatform.system}");
