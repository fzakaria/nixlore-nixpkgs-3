From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.reditorsupport.r: 3.2.0 -> 3.6.0
Date: Wed, 28 Oct 2026 21:43:42 +0000
Message-ID: <580244.patch.734f30e1797b@nixpkgs.nixlore.dev>
In-Reply-To: <580244@nixpkgs.nixlore.dev>
References: <580244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580244/commits/734f30e1797bdcb9bb68e1b5f9dc40327710ee35
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/reditorsupport.r/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/reditorsupport.r/default.nix b/pkgs/applications/editors/vscode/extensions/reditorsupport.r/default.nix
index c2e0a34f252b..17c349887b0a 100644
--- a/pkgs/applications/editors/vscode/extensions/reditorsupport.r/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/reditorsupport.r/default.nix
@@ -27,8 +27,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "r";
     publisher = "reditorsupport";
-    version = "3.2.0";
-    hash = "sha256-+/0drSLFq2lnUNIB1HMs4wwDLyImXU7+KyIOtDYe/R4=";
+    version = "3.6.0";
+    hash = "sha256-dJWs7/jNeNoUcGY56qSdgAWmJ1U4cS9e/ObebA5Hm5U=";
   };
   nativeBuildInputs = [
     jq
