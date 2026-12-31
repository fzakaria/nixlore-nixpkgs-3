From: "Max" <max@privatevoid.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] dix: adopt by manic-systems team
Date: Thu, 31 Dec 2026 15:01:20 +0000
Message-ID: <609856.patch.fe428edf9ac9@nixpkgs.nixlore.dev>
In-Reply-To: <609856@nixpkgs.nixlore.dev>
References: <609856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609856/commits/fe428edf9ac985a30884203e13ab6b67ad73f29f
X-GitHub-Login: max-privatevoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231150120.lkq_Cj5weI-fmJ8Fwuex8nDozX2Gps8N3W-BL0zv2F0@z>

---
 pkgs/by-name/di/dix/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/di/dix/package.nix b/pkgs/by-name/di/dix/package.nix
index 8329c9831865..0ce53996e2db 100644
--- a/pkgs/by-name/di/dix/package.nix
+++ b/pkgs/by-name/di/dix/package.nix
@@ -41,10 +41,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       "aarch64-darwin"
       "riscv64-linux"
     ];
-    maintainers = with lib.maintainers; [
-      faukah
-      NotAShelf
-    ];
+    teams = [ lib.teams.manic-systems ];
     mainProgram = "dix";
   };
 })
