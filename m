From: "Alex Leferry 2" <alexherbo2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cool-retro-term: Fix link to home page
Date: Sun, 07 Oct 2018 09:23:40 +0000
Message-ID: <47994.patch.82b2b9135a33@nixpkgs.nixlore.dev>
In-Reply-To: <47994@nixpkgs.nixlore.dev>
References: <47994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47994/commits/82b2b9135a331ea786d6c00df3c8e6df3d551159
X-GitHub-Login: alexherbo2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/cool-retro-term/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/cool-retro-term/default.nix b/pkgs/applications/misc/cool-retro-term/default.nix
index f4ad3a1c5382..c9cc2d6db424 100644
--- a/pkgs/applications/misc/cool-retro-term/default.nix
+++ b/pkgs/applications/misc/cool-retro-term/default.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
       feel of the old cathode tube screens. It has been designed to be
       eye-candy, customizable, and reasonably lightweight.
     '';
-    homepage = https://github.com/Swordifish90/cool-retro-term;
+    homepage = https://github.com/Swordfish90/cool-retro-term;
     license = with stdenv.lib.licenses; [ gpl2 gpl3 ];
     platforms = stdenv.lib.platforms.linux;
     maintainers = with stdenv.lib.maintainers; [ skeidel ];
