From: =?utf-8?q?Cl=C3=A9ment_B?= <clement@cbouvet.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Apply suggestion from @iv-nn
Date: Tue, 27 Oct 2026 14:29:53 +0000
Message-ID: <579675.patch.85614ac6c0fc@nixpkgs.nixlore.dev>
In-Reply-To: <579675@nixpkgs.nixlore.dev>
References: <579675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579675/commits/85614ac6c0fc2c370921a698c289aed452e7499a
X-GitHub-Login: CLEMENTINATOR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ivann <49885246+iv-nn@users.noreply.github.com>
---
 pkgs/by-name/mo/moonfin/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/moonfin/package.nix b/pkgs/by-name/mo/moonfin/package.nix
index f08782a0af38..0dbfac077b18 100644
--- a/pkgs/by-name/mo/moonfin/package.nix
+++ b/pkgs/by-name/mo/moonfin/package.nix
@@ -109,7 +109,7 @@ flutter347.buildFlutterApplication (finalAttrs: {
     description = "Jellyfin & Emby media client";
     homepage = "https://github.com/Moonfin-Client/Moonfin-Core";
     changelog = "https://github.com/Moonfin-Client/Moonfin-Core/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.gpl2Plus;
+    license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ clementinator ];
     mainProgram = "moonfin";
     platforms = lib.platforms.linux;
