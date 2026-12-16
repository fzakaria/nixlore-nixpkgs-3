From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] requestly: 26.6.29 -> 26.12.16
Date: Wed, 16 Dec 2026 13:34:01 +0000
Message-ID: <603202.patch.4f0b1146c412@nixpkgs.nixlore.dev>
In-Reply-To: <603202@nixpkgs.nixlore.dev>
References: <603202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603202/commits/4f0b1146c412b3e17073e8eabf03ccb02d3de0c2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/requestly/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/requestly/package.nix b/pkgs/by-name/re/requestly/package.nix
index a018ce69871b..abc9862988f0 100644
--- a/pkgs/by-name/re/requestly/package.nix
+++ b/pkgs/by-name/re/requestly/package.nix
@@ -6,10 +6,10 @@
 
 appimageTools.wrapType2 (finalAttrs: {
   pname = "requestly";
-  version = "26.6.29";
+  version = "26.12.16";
   src = fetchurl {
     url = "https://github.com/requestly/requestly-desktop-app/releases/download/v${finalAttrs.version}/Requestly-${finalAttrs.version}.AppImage";
-    hash = "sha256-TnHEt5CCGNb75KtDEzuDbkqba6V5Kqkl1JkPfHT6dPI=";
+    hash = "sha256-FkytIHHKTqE1A+24e7q8McEEd0b9t38QdmzksGc4b9Y=";
   };
 
   extraInstallCommands = ''
