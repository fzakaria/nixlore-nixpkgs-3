From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.anthropic.claude-code: 2.1.347 -> 2.1.351
Date: Thu, 17 Dec 2026 06:43:37 +0000
Message-ID: <603529.patch.2827a21a9222@nixpkgs.nixlore.dev>
In-Reply-To: <603529@nixpkgs.nixlore.dev>
References: <603529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603529/commits/2827a21a92221e88be3c44d2db1d59c75b5cfecd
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
index 187f989ab6bb..d12d6fec73de 100644
--- a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
@@ -21,22 +21,22 @@ vscode-utils.buildVscodeMarketplaceExtension (finalAttrs: {
       sources = {
         "x86_64-linux" = {
           arch = "linux-x64";
-          hash = "sha256-bLMAflxCbOZ2ekxxMfFb1PIGfAdO7noQTu9RGx7FnU4=";
+          hash = "sha256-2AoFJCdNsmqJ1qaaKlkjhrymi3xLBIWoq2OVIlykhnY=";
         };
         "aarch64-linux" = {
           arch = "linux-arm64";
-          hash = "sha256-XVL+8ekp3/Ip1OUoAOtVLflcLA1I+qK/t/A4UhCx9p0=";
+          hash = "sha256-/pWgzwPKJjLzFCyZ2QNAgZOXoER4G7hxf5qsXj6nhfk=";
         };
         "aarch64-darwin" = {
           arch = "darwin-arm64";
-          hash = "sha256-ZCVTAI2YMvjJd/u8vI5mX6D7D7Q0m+aRyJusUPu805Y=";
+          hash = "sha256-8NUF7q6O8gqLO9RRBvKyvXxxXhk4sRFtC1EBWGQ4m7c=";
         };
       };
     in
     {
       name = "claude-code";
       publisher = "anthropic";
-      version = "2.1.347";
+      version = "2.1.351";
     }
     // sources.${stdenvNoCC.hostPlatform.system}
       or (throw "Unsupported system ${stdenvNoCC.hostPlatform.system}");
