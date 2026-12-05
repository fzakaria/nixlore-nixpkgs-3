From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] powermanga: add iedame to maintainers
Date: Sat, 05 Dec 2026 12:19:06 +0000
Message-ID: <597910.patch.b9d1f4479492@nixpkgs.nixlore.dev>
In-Reply-To: <597910@nixpkgs.nixlore.dev>
References: <597910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597910/commits/b9d1f4479492cb80c18fef4456801de6652f7166
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/po/powermanga/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/powermanga/package.nix b/pkgs/by-name/po/powermanga/package.nix
index 3773e71f44ec..173f2242c1a7 100644
--- a/pkgs/by-name/po/powermanga/package.nix
+++ b/pkgs/by-name/po/powermanga/package.nix
@@ -111,7 +111,10 @@ stdenv.mkDerivation (finalAttrs: {
       power up your ship and get special powers, helpers and weapons.
     '';
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ fgaz ];
+    maintainers = with lib.maintainers; [
+      fgaz
+      iedame
+    ];
     platforms = lib.platforms.all;
   };
 })
