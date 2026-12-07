From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pies: add kamadorueda to maintainers
Date: Mon, 07 Dec 2026 21:50:54 +0000
Message-ID: <598960.patch.71683c1eac0c@nixpkgs.nixlore.dev>
In-Reply-To: <598960@nixpkgs.nixlore.dev>
References: <598960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598960/commits/71683c1eac0c35c81ae2f36854471f3dccd5bf69
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-6)
---
 pkgs/by-name/pi/pies/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/pies/package.nix b/pkgs/by-name/pi/pies/package.nix
index ad51f340a3e6..6814af2fbfb0 100644
--- a/pkgs/by-name/pi/pies/package.nix
+++ b/pkgs/by-name/pi/pies/package.nix
@@ -59,6 +59,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.gnu ++ lib.platforms.linux;
     broken = stdenv.hostPlatform.system == "aarch64-linux";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ kamadorueda ];
   };
 })
