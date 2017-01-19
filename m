From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] styx-themes.agency: fix version typo
Date: Thu, 19 Jan 2017 07:32:25 +0000
Message-ID: <21985.patch.806d8c19baad@nixpkgs.nixlore.dev>
In-Reply-To: <21985@nixpkgs.nixlore.dev>
References: <21985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21985/commits/806d8c19baad20652fd322c5546c4a32987b3fff
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/styx/themes.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/styx/themes.nix b/pkgs/applications/misc/styx/themes.nix
index 671372f62508..86904a73584d 100644
--- a/pkgs/applications/misc/styx/themes.nix
+++ b/pkgs/applications/misc/styx/themes.nix
@@ -28,7 +28,7 @@ in
 {
   agency = mkThemeDrv {
     themeName = "agency";
-    version   = "20167-01-17";
+    version   = "2017-01-17";
     src = {
       rev    = "3201f65841c9e7f97cc0ab0264cafb01b1620ed7";
       sha256 = "1b3547lzmhs1lmr9gln1yvh5xrsg92m8ngrjwf0ny91y81x04da6";
