From: "Grische" <github@grische.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.anthropic.claude-code: 2.1.355 -> 2.1.357
Date: Wed, 23 Dec 2026 06:24:13 +0000
Message-ID: <606291.patch.0ebcf0c41ad1@nixpkgs.nixlore.dev>
In-Reply-To: <606291@nixpkgs.nixlore.dev>
References: <606291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606291/commits/0ebcf0c41ad133ed9eef8a471c0993bf01fc3dfd
X-GitHub-Login: grische
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md

Assisted-by: Claude:claude-opus-5-6
---
 .../vscode/extensions/anthropic.claude-code/default.nix   | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
index 4d432b273356..c7109b905b13 100644
--- a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
@@ -21,22 +21,22 @@ vscode-utils.buildVscodeMarketplaceExtension (finalAttrs: {
       sources = {
         "x86_64-linux" = {
           arch = "linux-x64";
-          hash = "sha256-kFbSrea7+WY0IXxxKRQzvNmQHha762bL2g/drnXPPow=";
+          hash = "sha256-Gy5lrdL0XrWrD8cOnslfY6Y/PhOWdIgXvsqmX/Q4jms=";
         };
         "aarch64-linux" = {
           arch = "linux-arm64";
-          hash = "sha256-Hyopk4uwhxpyYUsS86Pj1D3XUX8OLCUVA8Dv4DrZ1vU=";
+          hash = "sha256-WJdDaidOR9n3NW6Nkq6Fqg8puSG7i9niKMlZMmJuV1U=";
         };
         "aarch64-darwin" = {
           arch = "darwin-arm64";
-          hash = "sha256-KvvRiXB7X7/KakYxRQ7wuroK8jsrHlFKi0GSMN6DqoE=";
+          hash = "sha256-E4QlvAe4Xlt4iliacZgFjVzIjoep0kLGinUOPeWjZaE=";
         };
       };
     in
     {
       name = "claude-code";
       publisher = "anthropic";
-      version = "2.1.355";
+      version = "2.1.357";
     }
     // sources.${stdenvNoCC.hostPlatform.system}
       or (throw "Unsupported system ${stdenvNoCC.hostPlatform.system}");
