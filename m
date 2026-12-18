From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.anthropic.claude-code: 2.1.351 -> 2.1.352
Date: Fri, 18 Dec 2026 06:57:09 +0000
Message-ID: <604080.patch.deeda2949a3d@nixpkgs.nixlore.dev>
In-Reply-To: <604080@nixpkgs.nixlore.dev>
References: <604080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604080/commits/deeda2949a3dde334a72975f9936ff1beb20ac93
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
index d12d6fec73de..18e55352924f 100644
--- a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
@@ -21,22 +21,22 @@ vscode-utils.buildVscodeMarketplaceExtension (finalAttrs: {
       sources = {
         "x86_64-linux" = {
           arch = "linux-x64";
-          hash = "sha256-2AoFJCdNsmqJ1qaaKlkjhrymi3xLBIWoq2OVIlykhnY=";
+          hash = "sha256-CDCZ0H403lmRmD9PooKdw7EzBUr7aOXxd3Rm+Oo7IYw=";
         };
         "aarch64-linux" = {
           arch = "linux-arm64";
-          hash = "sha256-/pWgzwPKJjLzFCyZ2QNAgZOXoER4G7hxf5qsXj6nhfk=";
+          hash = "sha256-jz/+P1clSGPD6fdH5hLDtHUP/ex5Z3FV3cCbuRLwquM=";
         };
         "aarch64-darwin" = {
           arch = "darwin-arm64";
-          hash = "sha256-8NUF7q6O8gqLO9RRBvKyvXxxXhk4sRFtC1EBWGQ4m7c=";
+          hash = "sha256-B1q5weBVn8W/2lPXxVBy17ZyuhNn8oNhiDqKmiLP4lk=";
         };
       };
     in
     {
       name = "claude-code";
       publisher = "anthropic";
-      version = "2.1.351";
+      version = "2.1.352";
     }
     // sources.${stdenvNoCC.hostPlatform.system}
       or (throw "Unsupported system ${stdenvNoCC.hostPlatform.system}");
