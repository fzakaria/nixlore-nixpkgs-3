From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.ms-windows-ai-studio.windows-ai-studio: 1.6.20 -> 1.6.24
Date: Wed, 25 Nov 2026 11:37:46 +0000
Message-ID: <593012.patch.558b7291dc76@nixpkgs.nixlore.dev>
In-Reply-To: <593012@nixpkgs.nixlore.dev>
References: <593012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593012/commits/558b7291dc767c1c09085f9870b0bfad11d88ed5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ms-windows-ai-studio.windows-ai-studio/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/ms-windows-ai-studio.windows-ai-studio/default.nix b/pkgs/applications/editors/vscode/extensions/ms-windows-ai-studio.windows-ai-studio/default.nix
index 1f6ec1048898..7f78f0a7ea65 100644
--- a/pkgs/applications/editors/vscode/extensions/ms-windows-ai-studio.windows-ai-studio/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/ms-windows-ai-studio.windows-ai-studio/default.nix
@@ -7,8 +7,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "windows-ai-studio";
     publisher = "ms-windows-ai-studio";
-    version = "1.6.20";
-    hash = "sha256-TObR2rXpFKnniGYEA4TLr+GktMULFjoo/CKG3j1CXFk=";
+    version = "1.6.24";
+    hash = "sha256-qOAR2eCLnVLWo0lLaSLg9vAbNfUTkGuojol41vt4kgI=";
   };
 
   meta = {
