From: =?utf-8?q?Carles_Pag=C3=A8s?= <page@cubata.homelinux.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] yafc: update expression to refer to maintainers list.
Date: Tue, 17 Jul 2012 20:28:05 +0000
Message-ID: <53.patch.03179bd37e34@nixpkgs.nixlore.dev>
In-Reply-To: <53@nixpkgs.nixlore.dev>
References: <53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53/commits/03179bd37e34b8141d7dccfd192e328409e735aa
X-GitHub-Login: cpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/yafc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/yafc/default.nix b/pkgs/applications/networking/yafc/default.nix
index 0ea77701211f..7089c7507db0 100644
--- a/pkgs/applications/networking/yafc/default.nix
+++ b/pkgs/applications/networking/yafc/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "ftp/sftp client with readline, autocompletion and bookmarks";
     homepage = http://www.yafc-ftp.com;
-    maintainers = [ "Carles Pagès <page@cubata.homelinux.net>" ];
+    maintainers = [ stdenv.lib.maintainers.page ];
     license = "GPLv2+";
   };
 }
