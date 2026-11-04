From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.betterthantomorrow.calva: 2.0.601 -> 2.0.615
Date: Wed, 04 Nov 2026 08:08:14 +0000
Message-ID: <583044.patch.c1583d93e33b@nixpkgs.nixlore.dev>
In-Reply-To: <583044@nixpkgs.nixlore.dev>
References: <583044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583044/commits/c1583d93e33bc03fd58f854b5608f1dde78c2d18
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/betterthantomorrow.calva/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/betterthantomorrow.calva/default.nix b/pkgs/applications/editors/vscode/extensions/betterthantomorrow.calva/default.nix
index 4806ecb22990..e337eec9260e 100644
--- a/pkgs/applications/editors/vscode/extensions/betterthantomorrow.calva/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/betterthantomorrow.calva/default.nix
@@ -11,8 +11,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "calva";
     publisher = "betterthantomorrow";
-    version = "2.0.601";
-    hash = "sha256-GgwWtuRxqWMCCC+JnKtvR5TgTxnwPdi89IzoS87vUvY=";
+    version = "2.0.615";
+    hash = "sha256-hjaST5KXy49djW/Y1MBggo40JsVPUPW9Ge8ESvpDp94=";
   };
 
   nativeBuildInputs = [
