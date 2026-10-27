From: =?utf-8?q?Cl=C3=A9ment_B?= <clement@cbouvet.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Apply suggestion from @GaetanLepage
Date: Tue, 27 Oct 2026 14:29:52 +0000
Message-ID: <579675.patch.27cf133fbc0f@nixpkgs.nixlore.dev>
In-Reply-To: <579675@nixpkgs.nixlore.dev>
References: <579675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579675/commits/27cf133fbc0f15bb29af4bcda3d05a7a733cea15
X-GitHub-Login: CLEMENTINATOR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Gaétan Lepage <gaetan@glepage.com>
---
 pkgs/by-name/mo/moonfin/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/moonfin/package.nix b/pkgs/by-name/mo/moonfin/package.nix
index 333706817f16..f08782a0af38 100644
--- a/pkgs/by-name/mo/moonfin/package.nix
+++ b/pkgs/by-name/mo/moonfin/package.nix
@@ -108,7 +108,7 @@ flutter347.buildFlutterApplication (finalAttrs: {
   meta = {
     description = "Jellyfin & Emby media client";
     homepage = "https://github.com/Moonfin-Client/Moonfin-Core";
-    changelog = "https://github.com/Moonfin-Client/Moonfin-Core/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/Moonfin-Client/Moonfin-Core/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ clementinator ];
     mainProgram = "moonfin";
