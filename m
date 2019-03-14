From: "Markus Schneider" <markus.schneider.sic+feijoas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/data/icons/flat-remix-icon-theme/default.nix
Date: Thu, 14 Mar 2019 19:01:54 +0000
Message-ID: <57659.patch.8b2e1676ba9a@nixpkgs.nixlore.dev>
In-Reply-To: <57659@nixpkgs.nixlore.dev>
References: <57659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57659/commits/8b2e1676ba9a23c2f851f20bae6af8432a5e30e9
X-GitHub-Login: feijoas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Renaud <c0bw3b@users.noreply.github.com>
---
 pkgs/data/icons/flat-remix-icon-theme/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/icons/flat-remix-icon-theme/default.nix b/pkgs/data/icons/flat-remix-icon-theme/default.nix
index 11f46dc63d30..f0e13b21dfd4 100644
--- a/pkgs/data/icons/flat-remix-icon-theme/default.nix
+++ b/pkgs/data/icons/flat-remix-icon-theme/default.nix
@@ -28,8 +28,8 @@ stdenv.mkDerivation rec  {
     description = "Flat remix is a pretty simple icon theme inspired on material design";
     homepage = https://drasite.com/flat-remix;
     license = with licenses; [ gpl3 ];
-    platforms = platforms.all;
+    platforms = platforms.linux;
     maintainers = with maintainers; [ mschneider ];
   };
 }
- 
\ No newline at end of file
+ 
