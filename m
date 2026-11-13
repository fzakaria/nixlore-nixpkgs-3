From: "Boris Li" <72115911+yippii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] notion-calendar-app: update meta.description to convention
Date: Fri, 13 Nov 2026 22:18:58 +0000
Message-ID: <587863.patch.5d52d91ee760@nixpkgs.nixlore.dev>
In-Reply-To: <587863@nixpkgs.nixlore.dev>
References: <587863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587863/commits/5d52d91ee760b184adfa8bbea3b56a87e954bc16
X-GitHub-Login: yippii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/notion-calendar-app/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/no/notion-calendar-app/package.nix b/pkgs/by-name/no/notion-calendar-app/package.nix
index 6b2231016c57..0273c4ffd7ec 100644
--- a/pkgs/by-name/no/notion-calendar-app/package.nix
+++ b/pkgs/by-name/no/notion-calendar-app/package.nix
@@ -27,7 +27,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    description = "Time, scheduling, and tasks — all in one beautiful calendar.";
+    description = "Calendar app from Notion";
     homepage = "https://www.notion.com/product/calendar";
     license = lib.licenses.unfree;
     maintainers = [ lib.maintainers.yippii ];
