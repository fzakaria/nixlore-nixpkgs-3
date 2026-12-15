From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] irori-unwrapped: add iedame to maintainers
Date: Tue, 15 Dec 2026 04:54:37 +0000
Message-ID: <602633.patch.254b05094941@nixpkgs.nixlore.dev>
In-Reply-To: <602633@nixpkgs.nixlore.dev>
References: <602633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602633/commits/254b05094941341bbd528db893136f6ad6cc66d7
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ir/irori-unwrapped/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ir/irori-unwrapped/package.nix b/pkgs/by-name/ir/irori-unwrapped/package.nix
index cfda2d97f27f..d721d5b493f2 100644
--- a/pkgs/by-name/ir/irori-unwrapped/package.nix
+++ b/pkgs/by-name/ir/irori-unwrapped/package.nix
@@ -229,7 +229,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://irori.app";
     changelog = "https://github.com/irori-app/irori/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ keenanweaver ];
+    maintainers = with lib.maintainers; [
+      iedame
+      keenanweaver
+    ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "irori";
   };
