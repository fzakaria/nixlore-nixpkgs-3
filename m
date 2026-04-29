From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] pixi: update changelog
Date: Wed, 29 Apr 2026 23:57:44 +0000
Message-ID: <514904.patch.7721360c4810@nixpkgs.nixlore.dev>
In-Reply-To: <514904@nixpkgs.nixlore.dev>
References: <514904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514904/commits/7721360c48102662d27051cdda6ccf0055366f21
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixi/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/pixi/package.nix b/pkgs/by-name/pi/pixi/package.nix
index 8b9acb380bfe..fa79cd0ea734 100644
--- a/pkgs/by-name/pi/pixi/package.nix
+++ b/pkgs/by-name/pi/pixi/package.nix
@@ -70,7 +70,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Package management made easy";
     homepage = "https://pixi.sh/";
-    changelog = "https://pixi.sh/latest/CHANGELOG";
+    changelog = "https://pixi.prefix.dev/latest/CHANGELOG/";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
       esteve
