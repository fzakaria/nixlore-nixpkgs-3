From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] bugdom: fix license
Date: Sat, 02 Jan 2027 09:40:41 +0000
Message-ID: <610496.patch.d294e8508e4b@nixpkgs.nixlore.dev>
In-Reply-To: <610496@nixpkgs.nixlore.dev>
References: <610496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610496/commits/d294e8508e4b6cc6567862f86a04a283b69b1fd7
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bugdom/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bu/bugdom/package.nix b/pkgs/by-name/bu/bugdom/package.nix
index 20f0328b9544..162eddb467a4 100644
--- a/pkgs/by-name/bu/bugdom/package.nix
+++ b/pkgs/by-name/bu/bugdom/package.nix
@@ -81,7 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Port of Bugdom, a 1999 Macintosh game by Pangea Software, for modern operating systems";
     homepage = "https://github.com/jorio/Bugdom";
-    license = lib.licenses.cc-by-sa-40;
+    license = lib.licenses.cc-by-nc-sa-40;
     maintainers = with lib.maintainers; [
       iedame
       lux
