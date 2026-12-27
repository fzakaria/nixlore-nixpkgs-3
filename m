From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.streetsidesoftware.code-spell-checker-german: 3.0.2 -> 3.0.4
Date: Sun, 27 Dec 2026 00:40:13 +0000
Message-ID: <607831.patch.344d87984383@nixpkgs.nixlore.dev>
In-Reply-To: <607831@nixpkgs.nixlore.dev>
References: <607831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607831/commits/344d8798438304ca45414e955e0161336a7ba688
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../streetsidesoftware.code-spell-checker-german/default.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/streetsidesoftware.code-spell-checker-german/default.nix b/pkgs/applications/editors/vscode/extensions/streetsidesoftware.code-spell-checker-german/default.nix
index 9b219ec5e480..660fd8ba06ed 100644
--- a/pkgs/applications/editors/vscode/extensions/streetsidesoftware.code-spell-checker-german/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/streetsidesoftware.code-spell-checker-german/default.nix
@@ -4,8 +4,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "code-spell-checker-german";
     publisher = "streetsidesoftware";
-    version = "3.0.2";
-    hash = "sha256-oWTS5AwaqAzE9+OjX4XWjhqddcbLGstiYh8bE9COk3M=";
+    version = "3.0.4";
+    hash = "sha256-FbtIepjqHsT5NeR1WFHx4BWfwd8LPFlLe80/Lrt3E1E=";
   };
   meta = {
     changelog = "https://marketplace.visualstudio.com/items/streetsidesoftware.code-spell-checker-german/changelog";
