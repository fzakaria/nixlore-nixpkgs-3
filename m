From: "Armijn Hemel" <armijn@tjaldur.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cleanup for license field
Date: Sat, 13 May 2017 17:35:32 +0000
Message-ID: <25765.patch.61b456ca1422@nixpkgs.nixlore.dev>
In-Reply-To: <25765@nixpkgs.nixlore.dev>
References: <25765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25765/commits/61b456ca1422804c1e0dcbea11b545e09de11810
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/mate/atril/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/mate/atril/default.nix b/pkgs/desktops/mate/atril/default.nix
index ac489fe61ac1..60d2b0d9884b 100644
--- a/pkgs/desktops/mate/atril/default.nix
+++ b/pkgs/desktops/mate/atril/default.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Atril is a simple multi-page document viewer for the MATE desktop";
     homepage = "http://mate-desktop.org";
-    license = with stdenv.lib.licenses; [ gpl2 ];
+    license = stdenv.lib.licenses.gpl2;
     platforms = stdenv.lib.platforms.unix;
   };
 }
