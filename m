From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] labymod-launcher: 3.2.4 -> 3.2.5
Date: Tue, 22 Dec 2026 12:50:04 +0000
Message-ID: <605974.patch.026e70571453@nixpkgs.nixlore.dev>
In-Reply-To: <605974@nixpkgs.nixlore.dev>
References: <605974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605974/commits/026e70571453d6147d2a2dff5263296f3b48bfc0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222125004.bRDK07Dzd95B57kyjTVMgnUf64eBEUArW9HGYz9sTfE@z>

---
 pkgs/by-name/la/labymod-launcher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/labymod-launcher/package.nix b/pkgs/by-name/la/labymod-launcher/package.nix
index f4d03b178b41..8358ef9ae0b4 100644
--- a/pkgs/by-name/la/labymod-launcher/package.nix
+++ b/pkgs/by-name/la/labymod-launcher/package.nix
@@ -6,11 +6,11 @@
 
 appimageTools.wrapType2 (finalAttrs: {
   pname = "labymod-launcher";
-  version = "3.2.4";
+  version = "3.2.5";
   src = fetchurl {
     name = "labymod-launcher";
     url = "https://releases.r2.labymod.net/launcher/stable/linux/x64/LabyMod%20Launcher-${finalAttrs.version}-x86_64.AppImage";
-    hash = "sha256-u7OPjCiDx3VxhsauNvzWLXAb5oLrl2bRKWS4g2GJJ+U=";
+    hash = "sha256-KR1rwJdv6UBIvPZbOos1XF05bE/Av6AG9zXePcRPr2c=";
   };
 
   extraInstallCommands = ''
