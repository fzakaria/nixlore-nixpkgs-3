From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] harsh: add kamadorueda to maintainers
Date: Sat, 26 Dec 2026 20:09:32 +0000
Message-ID: <607747.patch.bc2097526168@nixpkgs.nixlore.dev>
In-Reply-To: <607747@nixpkgs.nixlore.dev>
References: <607747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607747/commits/bc2097526168983dbcc39667803f89add9797ca8
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (model: Claude Sonnet 5.6)
---
 pkgs/by-name/ha/harsh/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ha/harsh/package.nix b/pkgs/by-name/ha/harsh/package.nix
index e2b13e2cafd9..2bded2b8387d 100644
--- a/pkgs/by-name/ha/harsh/package.nix
+++ b/pkgs/by-name/ha/harsh/package.nix
@@ -44,7 +44,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/wakatara/harsh";
     changelog = "https://github.com/wakatara/harsh/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ kamadorueda ];
     mainProgram = "harsh";
   };
 })
