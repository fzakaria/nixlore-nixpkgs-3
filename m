From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simplenote: 2.27.1 -> 2.27.3
Date: Mon, 20 Jul 2026 17:36:13 +0000
Message-ID: <543917.patch.28455481e139@nixpkgs.nixlore.dev>
In-Reply-To: <543917@nixpkgs.nixlore.dev>
References: <543917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543917/commits/28455481e1399af851f0df95d6ab91e3cf8821a5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simplenote/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/simplenote/package.nix b/pkgs/by-name/si/simplenote/package.nix
index 8f9a3cfb134f..42a41c5653f0 100644
--- a/pkgs/by-name/si/simplenote/package.nix
+++ b/pkgs/by-name/si/simplenote/package.nix
@@ -8,10 +8,10 @@
 
 appimageTools.wrapType2 (finalAttrs: {
   pname = "simplenote";
-  version = "2.27.1";
+  version = "2.27.3";
   src = fetchurl {
     url = "https://github.com/Automattic/simplenote-electron/releases/download/v${finalAttrs.version}/Simplenote-linux-${finalAttrs.version}-x86_64.AppImage";
-    hash = "sha512-jf9mnmf+5Xcowxgx7uizWVmv88gPdYwojQ2f+xhbqnXaHD3dSbcW2YdxiV3qjmFsRzUgwZvBVOGpOMvnSHuQDA==";
+    hash = "sha256-eY8Z82XbPgUeUjcRK0t6Rmvx+8zyDQH73E+VPRiwnvc=";
   };
 
   extraInstallCommands = ''
