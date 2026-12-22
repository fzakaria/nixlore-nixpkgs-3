From: "Grische" <github@grische.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.anthropic.claude-code: 2.1.354 -> 2.1.355
Date: Tue, 22 Dec 2026 10:22:47 +0000
Message-ID: <605939.patch.316a80e91017@nixpkgs.nixlore.dev>
In-Reply-To: <605939@nixpkgs.nixlore.dev>
References: <605939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605939/commits/316a80e91017e4b8a96c9ca372ccbbccf1c6997d
X-GitHub-Login: grische
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md

Assisted-by: Claude:claude-sonnet-5-5
---
 .../vscode/extensions/anthropic.claude-code/default.nix   | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
index 2e720d9af863..4d432b273356 100644
--- a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
@@ -21,22 +21,22 @@ vscode-utils.buildVscodeMarketplaceExtension (finalAttrs: {
       sources = {
         "x86_64-linux" = {
           arch = "linux-x64";
-          hash = "sha256-royc4+IMTHh2Elqo89dQpfTM7KpUHiIHFMVSKj+qDWQ=";
+          hash = "sha256-kFbSrea7+WY0IXxxKRQzvNmQHha762bL2g/drnXPPow=";
         };
         "aarch64-linux" = {
           arch = "linux-arm64";
-          hash = "sha256-jAyl9te1T0G9bGfxWvHTZOvMlEhDGY+gQeBdLtEylBo=";
+          hash = "sha256-Hyopk4uwhxpyYUsS86Pj1D3XUX8OLCUVA8Dv4DrZ1vU=";
         };
         "aarch64-darwin" = {
           arch = "darwin-arm64";
-          hash = "sha256-keoJAu/tTlyNZDI1NdkKAwouY+F3W3PW2LN3wMgFh74=";
+          hash = "sha256-KvvRiXB7X7/KakYxRQ7wuroK8jsrHlFKi0GSMN6DqoE=";
         };
       };
     in
     {
       name = "claude-code";
       publisher = "anthropic";
-      version = "2.1.354";
+      version = "2.1.355";
     }
     // sources.${stdenvNoCC.hostPlatform.system}
       or (throw "Unsupported system ${stdenvNoCC.hostPlatform.system}");
