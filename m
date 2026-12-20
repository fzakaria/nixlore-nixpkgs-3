From: "euxane" <euxane.trangirard@euxane.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.sponsorblock: hand over maintainership euxane -> colinsane
Date: Sun, 20 Dec 2026 01:49:05 +0000
Message-ID: <604900.patch.4fb636b0442e@nixpkgs.nixlore.dev>
In-Reply-To: <604900@nixpkgs.nixlore.dev>
References: <604900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604900/commits/4fb636b0442e55c65558d04db1a893198e2298ec
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/590978#issuecomment-7086576245

(cherry picked from commit 27451e67ca7061b80bda10ba7022f2add7c62a0e)
---
 pkgs/by-name/mp/mpv/scripts/sponsorblock.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mp/mpv/scripts/sponsorblock.nix b/pkgs/by-name/mp/mpv/scripts/sponsorblock.nix
index b65646c079a5..eaa8ad6ae6b1 100644
--- a/pkgs/by-name/mp/mpv/scripts/sponsorblock.nix
+++ b/pkgs/by-name/mp/mpv/scripts/sponsorblock.nix
@@ -47,6 +47,6 @@ buildLua {
     description = "Script for mpv to skip sponsored segments of YouTube videos";
     homepage = "https://github.com/po5/mpv_sponsorblock";
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ euxane ];
+    maintainers = with lib.maintainers; [ colinsane ];
   };
 }
