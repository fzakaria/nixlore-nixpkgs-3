From: =?utf-8?q?Josef_Kemetm=C3=BCller?= <josef.kemetmueller@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ncview: Unmark as broken
Date: Sat, 25 Apr 2020 20:51:31 +0000
Message-ID: <86023.patch.1489d61a4dd6@nixpkgs.nixlore.dev>
In-Reply-To: <86023@nixpkgs.nixlore.dev>
References: <86023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86023/commits/1489d61a4dd629c6ca79794056fb9367395dc2ee
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested that the GUI works using an example netCDF file.
---
 pkgs/tools/X11/ncview/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/X11/ncview/default.nix b/pkgs/tools/X11/ncview/default.nix
index eb084f24392e..1f793aa6c4c9 100644
--- a/pkgs/tools/X11/ncview/default.nix
+++ b/pkgs/tools/X11/ncview/default.nix
@@ -21,6 +21,5 @@ in stdenv.mkDerivation {
     homepage    = "http://meteora.ucsd.edu/~pierce/ncview_home_page.html";
     license = licenses.gpl3;
     maintainers = with maintainers; [ jmettes ];
-    broken = true;
   };
 }
