From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] vscode-extensions.anthropic.claude-code: 2.1.352 -> 2.1.353
Date: Mon, 21 Dec 2026 21:34:54 +0000
Message-ID: <605724.patch.4933ba8d909b@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/4933ba8d909b7e1b2c96dc11b97a931ed31cc593
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../vscode/extensions/anthropic.claude-code/default.nix   | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
index 18e55352924f..d16f19086014 100644
--- a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
@@ -21,22 +21,22 @@ vscode-utils.buildVscodeMarketplaceExtension (finalAttrs: {
       sources = {
         "x86_64-linux" = {
           arch = "linux-x64";
-          hash = "sha256-CDCZ0H403lmRmD9PooKdw7EzBUr7aOXxd3Rm+Oo7IYw=";
+          hash = "sha256-pCWgAZaRjJJqFkFyqJU+SFpKvN9Nt5Yi8t4ucoGH8co=";
         };
         "aarch64-linux" = {
           arch = "linux-arm64";
-          hash = "sha256-jz/+P1clSGPD6fdH5hLDtHUP/ex5Z3FV3cCbuRLwquM=";
+          hash = "sha256-pyN8czYe/V2Gz54ugDPeJog62PeBGvnmbKQFkdPK9Ew=";
         };
         "aarch64-darwin" = {
           arch = "darwin-arm64";
-          hash = "sha256-B1q5weBVn8W/2lPXxVBy17ZyuhNn8oNhiDqKmiLP4lk=";
+          hash = "sha256-ZV/rlihdEZgBgxwdCUmKwB4+KOnl6ZYGQX3YxaqoCPY=";
         };
       };
     in
     {
       name = "claude-code";
       publisher = "anthropic";
-      version = "2.1.352";
+      version = "2.1.353";
     }
     // sources.${stdenvNoCC.hostPlatform.system}
       or (throw "Unsupported system ${stdenvNoCC.hostPlatform.system}");
