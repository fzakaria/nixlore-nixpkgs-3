From: "Armijn Hemel" <armijn@tjaldur.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] change description
Date: Sat, 13 May 2017 17:35:33 +0000
Message-ID: <25765.patch.9c72fd260465@nixpkgs.nixlore.dev>
In-Reply-To: <25765@nixpkgs.nixlore.dev>
References: <25765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25765/commits/9c72fd260465a05cca2ed58a651201325e334677
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/mate/atril/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/mate/atril/default.nix b/pkgs/desktops/mate/atril/default.nix
index 60d2b0d9884b..197c5470d2bd 100644
--- a/pkgs/desktops/mate/atril/default.nix
+++ b/pkgs/desktops/mate/atril/default.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
   configureFlags = [ "--disable-caja" ];
   
   meta = {
-    description = "Atril is a simple multi-page document viewer for the MATE desktop";
+    description = "A simple multi-page document viewer for the MATE desktop";
     homepage = "http://mate-desktop.org";
     license = stdenv.lib.licenses.gpl2;
     platforms = stdenv.lib.platforms.unix;
