From: "MayBeLinux" <joshutinel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whatsapp-for-mac: 2.26.48.19 -> 2.27.1.14
Date: Tue, 15 Dec 2026 16:14:46 +0000
Message-ID: <602833.patch.ce430657226a@nixpkgs.nixlore.dev>
In-Reply-To: <602833@nixpkgs.nixlore.dev>
References: <602833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602833/commits/ce430657226a9c0e36d5c4d4afa62d2a8a29ee2c
X-GitHub-Login: MayBeLinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/wh/whatsapp-for-mac/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wh/whatsapp-for-mac/package.nix b/pkgs/by-name/wh/whatsapp-for-mac/package.nix
index d0c90ad8d25b..e4f4c573a237 100644
--- a/pkgs/by-name/wh/whatsapp-for-mac/package.nix
+++ b/pkgs/by-name/wh/whatsapp-for-mac/package.nix
@@ -10,13 +10,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "whatsapp-for-mac";
-  version = "2.26.48.19";
+  version = "2.27.1.14";
 
   src = fetchzip {
     extension = "zip";
     name = "WhatsApp.app";
     url = "https://web.whatsapp.com/desktop/mac_native/release/?version=${finalAttrs.version}&extension=zip&configuration=Release&branch=master";
-    hash = "sha256-om+4+Z6G1D2BsqGY3ZaTWDPlr3a5mIzsHZjydEL2EJw=";
+    hash = "sha256-FG1U3scmQq+wqC6BVzn7ImpMwlJDC4gtbbiJ89lOI+0=";
   };
 
   dontConfigure = true;
