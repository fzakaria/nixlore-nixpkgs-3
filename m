From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/37] vscode-extensions.github.github-vscode-theme: 6.3.5 -> 6.5.0
Date: Wed, 11 Nov 2026 14:25:15 +0000
Message-ID: <586747.patch.4ba12f3a34aa@nixpkgs.nixlore.dev>
In-Reply-To: <586747@nixpkgs.nixlore.dev>
References: <586747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586747/commits/4ba12f3a34aabd7d7bf14d874d72a0a831309784
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 1320bd884123..9d574ac64a2b 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1990,8 +1990,8 @@ let
         mktplcRef = {
           name = "github-vscode-theme";
           publisher = "github";
-          version = "6.3.5";
-          hash = "sha256-dOadoYBPcYrpzmqOpJwG+/nPwTfJtlsOFDU3FctdR0o=";
+          version = "6.5.0";
+          hash = "sha256-NWSfa6zWN2lysBAsgsMNCxT9ITTj6tI8TX1ysc7WXXs=";
         };
         meta = {
           description = "GitHub theme for VS Code";
