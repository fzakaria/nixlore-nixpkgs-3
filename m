From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fiddler-everywhere: 8.5.0 -> 8.5.2
Date: Tue, 15 Dec 2026 09:09:12 +0000
Message-ID: <602700.patch.ce3fb9a8fa0c@nixpkgs.nixlore.dev>
In-Reply-To: <602700@nixpkgs.nixlore.dev>
References: <602700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602700/commits/ce3fb9a8fa0c5f1ed6581c98a82cc4253cf0b381
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fiddler-everywhere/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/fiddler-everywhere/package.nix b/pkgs/by-name/fi/fiddler-everywhere/package.nix
index f02d629d8ae3..8973641b32f7 100644
--- a/pkgs/by-name/fi/fiddler-everywhere/package.nix
+++ b/pkgs/by-name/fi/fiddler-everywhere/package.nix
@@ -8,10 +8,10 @@
 
 appimageTools.wrapType2 (finalAttrs: {
   pname = "fiddler-everywhere";
-  version = "8.5.0";
+  version = "8.5.2";
   src = fetchurl {
     url = "https://downloads.getfiddler.com/linux/fiddler-everywhere-${finalAttrs.version}.AppImage";
-    hash = "sha256-0UiRqfB9mxwLKuKhgQVjkB25blpHpLGVDANTgRz3aqQ=";
+    hash = "sha256-qclLuOpwokQ4dIjVIFV0xPPHJwkMoDWj95ZEB/5uYUo=";
   };
 
   extraPkgs = pkgs: [ pkgs.icu ];
