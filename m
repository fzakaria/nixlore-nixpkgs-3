From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.anthropic.claude-code: 2.1.353 -> 2.1.354
Date: Mon, 21 Dec 2026 19:39:29 +0000
Message-ID: <605669.patch.1295e07f7143@nixpkgs.nixlore.dev>
In-Reply-To: <605669@nixpkgs.nixlore.dev>
References: <605669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605669/commits/1295e07f71430f01ad8e3df7d5a6504b51cbf404
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../vscode/extensions/anthropic.claude-code/default.nix   | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
index d16f19086014..2e720d9af863 100644
--- a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
@@ -21,22 +21,22 @@ vscode-utils.buildVscodeMarketplaceExtension (finalAttrs: {
       sources = {
         "x86_64-linux" = {
           arch = "linux-x64";
-          hash = "sha256-pCWgAZaRjJJqFkFyqJU+SFpKvN9Nt5Yi8t4ucoGH8co=";
+          hash = "sha256-royc4+IMTHh2Elqo89dQpfTM7KpUHiIHFMVSKj+qDWQ=";
         };
         "aarch64-linux" = {
           arch = "linux-arm64";
-          hash = "sha256-pyN8czYe/V2Gz54ugDPeJog62PeBGvnmbKQFkdPK9Ew=";
+          hash = "sha256-jAyl9te1T0G9bGfxWvHTZOvMlEhDGY+gQeBdLtEylBo=";
         };
         "aarch64-darwin" = {
           arch = "darwin-arm64";
-          hash = "sha256-ZV/rlihdEZgBgxwdCUmKwB4+KOnl6ZYGQX3YxaqoCPY=";
+          hash = "sha256-keoJAu/tTlyNZDI1NdkKAwouY+F3W3PW2LN3wMgFh74=";
         };
       };
     in
     {
       name = "claude-code";
       publisher = "anthropic";
-      version = "2.1.353";
+      version = "2.1.354";
     }
     // sources.${stdenvNoCC.hostPlatform.system}
       or (throw "Unsupported system ${stdenvNoCC.hostPlatform.system}");
