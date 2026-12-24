From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.anthropic.claude-code: 2.1.357 -> 2.1.358
Date: Thu, 24 Dec 2026 12:09:01 +0000
Message-ID: <606884.patch.6f10d9023f52@nixpkgs.nixlore.dev>
In-Reply-To: <606884@nixpkgs.nixlore.dev>
References: <606884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606884/commits/6f10d9023f5271f7272867e1c615620725746aa5
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224120901.ijTaxkOwUBJTAvvVNILIo1YksGbkDLnj2cnBkKmXh0s@z>

https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md

Assisted-by: Claude Code (Claude Opus 5.6)
---
 .../vscode/extensions/anthropic.claude-code/default.nix   | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
index c7109b905b13..4b6ec26faded 100644
--- a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
@@ -21,22 +21,22 @@ vscode-utils.buildVscodeMarketplaceExtension (finalAttrs: {
       sources = {
         "x86_64-linux" = {
           arch = "linux-x64";
-          hash = "sha256-Gy5lrdL0XrWrD8cOnslfY6Y/PhOWdIgXvsqmX/Q4jms=";
+          hash = "sha256-CiTM+709E2/vmdj3oNt04EdGmy+TrpY8GgjoanBjg/A=";
         };
         "aarch64-linux" = {
           arch = "linux-arm64";
-          hash = "sha256-WJdDaidOR9n3NW6Nkq6Fqg8puSG7i9niKMlZMmJuV1U=";
+          hash = "sha256-P15ZjbFR4pcEShtzzV8YrI8M4dLUlXgPq+aq2SltYvs=";
         };
         "aarch64-darwin" = {
           arch = "darwin-arm64";
-          hash = "sha256-E4QlvAe4Xlt4iliacZgFjVzIjoep0kLGinUOPeWjZaE=";
+          hash = "sha256-z6zLjysDv0K0Osfo2XfGU7O/GG6MujNS7Hm1TqeHmxQ=";
         };
       };
     in
     {
       name = "claude-code";
       publisher = "anthropic";
-      version = "2.1.357";
+      version = "2.1.358";
     }
     // sources.${stdenvNoCC.hostPlatform.system}
       or (throw "Unsupported system ${stdenvNoCC.hostPlatform.system}");
