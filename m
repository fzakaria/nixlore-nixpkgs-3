From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.streetsidesoftware.code-spell-checker-french: 1.0.2 -> 1.0.3
Date: Thu, 24 Dec 2026 11:52:47 +0000
Message-ID: <606879.patch.a472b3c256dc@nixpkgs.nixlore.dev>
In-Reply-To: <606879@nixpkgs.nixlore.dev>
References: <606879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606879/commits/a472b3c256dcc8d340b6656a889b0be46cb7aec3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../streetsidesoftware.code-spell-checker-french/default.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/streetsidesoftware.code-spell-checker-french/default.nix b/pkgs/applications/editors/vscode/extensions/streetsidesoftware.code-spell-checker-french/default.nix
index 761c0dc9e978..1785ffaf6074 100644
--- a/pkgs/applications/editors/vscode/extensions/streetsidesoftware.code-spell-checker-french/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/streetsidesoftware.code-spell-checker-french/default.nix
@@ -4,8 +4,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "code-spell-checker-french";
     publisher = "streetsidesoftware";
-    version = "1.0.2";
-    hash = "sha256-Lmfs67krcFrNHXsrdBlOP5pyE2a4yKE570tv39of1PQ=";
+    version = "1.0.3";
+    hash = "sha256-KMym7l89dlsY/Yd76ZNtXkiFMCO8GS/BOjxmC7We8Lk=";
   };
   meta = {
     changelog = "https://marketplace.visualstudio.com/items/streetsidesoftware.code-spell-checker-french/changelog";
