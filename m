From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xlights: 2026.22 -> 2026.24
Date: Tue, 29 Dec 2026 05:57:04 +0000
Message-ID: <608819.patch.53a2cddc037d@nixpkgs.nixlore.dev>
In-Reply-To: <608819@nixpkgs.nixlore.dev>
References: <608819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608819/commits/53a2cddc037db2f9e0c7921aedd344dde908b546
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xl/xlights/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xl/xlights/package.nix b/pkgs/by-name/xl/xlights/package.nix
index 6e90940e3842..086a28825313 100644
--- a/pkgs/by-name/xl/xlights/package.nix
+++ b/pkgs/by-name/xl/xlights/package.nix
@@ -6,11 +6,11 @@
 
 appimageTools.wrapType2 (finalAttrs: {
   pname = "xlights";
-  version = "2026.22";
+  version = "2026.24";
 
   src = fetchurl {
     url = "https://github.com/smeighan/xLights/releases/download/${finalAttrs.version}/xLights-${finalAttrs.version}-x86_64.AppImage";
-    hash = "sha256-w6bxVltxM47DsUBdqR3ePgikVZ6GzKNGK64v7cIwuHI=";
+    hash = "sha256-i9rcF7fGaCI/CpWywfKpQfZQFF8NFsjkhdTuCQcL15A=";
   };
 
   extraInstallCommands = ''
