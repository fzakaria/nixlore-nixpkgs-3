From: "Alexis Williams" <alexis@typedr.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.anthropic.claude-code: 2.1.347 -> 2.1.348
Date: Wed, 16 Dec 2026 01:48:39 +0000
Message-ID: <603024.patch.129aeee64784@nixpkgs.nixlore.dev>
In-Reply-To: <603024@nixpkgs.nixlore.dev>
References: <603024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603024/commits/129aeee64784e861c8ed9df37fd8255e9aaabc3b
X-GitHub-Login: typedrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../vscode/extensions/anthropic.claude-code/default.nix   | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
index 187f989ab6bb..0f6e33432168 100644
--- a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
@@ -21,22 +21,22 @@ vscode-utils.buildVscodeMarketplaceExtension (finalAttrs: {
       sources = {
         "x86_64-linux" = {
           arch = "linux-x64";
-          hash = "sha256-bLMAflxCbOZ2ekxxMfFb1PIGfAdO7noQTu9RGx7FnU4=";
+          hash = "sha256-2IWfY+rFrNt+5l5o/1AUryqebQv3s9PXBAPjttSCYaA=";
         };
         "aarch64-linux" = {
           arch = "linux-arm64";
-          hash = "sha256-XVL+8ekp3/Ip1OUoAOtVLflcLA1I+qK/t/A4UhCx9p0=";
+          hash = "sha256-ncKUz4h87ekyXfpj/+w3ZwpHV9xT5KqFZ3S0WmhIQVI=";
         };
         "aarch64-darwin" = {
           arch = "darwin-arm64";
-          hash = "sha256-ZCVTAI2YMvjJd/u8vI5mX6D7D7Q0m+aRyJusUPu805Y=";
+          hash = "sha256-v+9ioAdkqnW2vvubHkVQ8BZhzgnUbvWpuXvXASJ1/j0=";
         };
       };
     in
     {
       name = "claude-code";
       publisher = "anthropic";
-      version = "2.1.347";
+      version = "2.1.348";
     }
     // sources.${stdenvNoCC.hostPlatform.system}
       or (throw "Unsupported system ${stdenvNoCC.hostPlatform.system}");
