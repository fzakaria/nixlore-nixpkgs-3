From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/32] pioneer: use https for homepage
Date: Tue, 22 Aug 2017 17:58:29 +0000
Message-ID: <28475.patch.98078626441d@nixpkgs.nixlore.dev>
In-Reply-To: <28475@nixpkgs.nixlore.dev>
References: <28475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28475/commits/98078626441daec68f68519eae27255e8471e6d8
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/pioneer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/pioneer/default.nix b/pkgs/games/pioneer/default.nix
index 6aff76969956..51f2b6a8c4e4 100644
--- a/pkgs/games/pioneer/default.nix
+++ b/pkgs/games/pioneer/default.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     description = "Pioneer is a space adventure game set in the Milky Way galaxy at the turn of the 31st century";
-    homepage = http://pioneerspacesim.net;
+    homepage = https://pioneerspacesim.net;
     license = with licenses; [
         gpl3 cc-by-sa-30
     ];
