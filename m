From: "ndowens" <ndowens04@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xdo: Maintainers to list
Date: Fri, 03 Mar 2017 00:59:19 +0000
Message-ID: <23415.patch.5c6bc0f60b29@nixpkgs.nixlore.dev>
In-Reply-To: <23415@nixpkgs.nixlore.dev>
References: <23415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23415/commits/5c6bc0f60b290c7ca66c962565de8da12588f0f8
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/xdo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/xdo/default.nix b/pkgs/tools/misc/xdo/default.nix
index 45591ec56c9b..a07c1507218d 100644
--- a/pkgs/tools/misc/xdo/default.nix
+++ b/pkgs/tools/misc/xdo/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
    meta = with stdenv.lib; {
      description = "Small X utility to perform elementary actions on windows";
      homepage = "https://github.com/baskerville/xdo";
-     maintainers = maintainers.meisternu;
+     maintainers = with maintainers; [ meisternu ];
      license = licenses.bsd2;
      platforms = platforms.linux;
    };
