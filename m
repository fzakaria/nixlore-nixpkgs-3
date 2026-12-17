From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] euro-office-desktopeditors: 9.3.8 -> 9.3.9
Date: Thu, 17 Dec 2026 15:28:15 +0000
Message-ID: <603816.patch.e28bbf9bc47a@nixpkgs.nixlore.dev>
In-Reply-To: <603816@nixpkgs.nixlore.dev>
References: <603816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603816/commits/e28bbf9bc47abd4674ac2a4c77423199771637ff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eu/euro-office-desktopeditors/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/eu/euro-office-desktopeditors/package.nix b/pkgs/by-name/eu/euro-office-desktopeditors/package.nix
index 04709cff0eee..317693c1510c 100644
--- a/pkgs/by-name/eu/euro-office-desktopeditors/package.nix
+++ b/pkgs/by-name/eu/euro-office-desktopeditors/package.nix
@@ -87,11 +87,11 @@ let
 
   derivation = stdenv.mkDerivation (finalAttrs: {
     pname = "euro-office-desktopeditors";
-    version = "9.3.8";
+    version = "9.3.9";
     src =
       (fetchurl {
         url = "https://github.com/Euro-Office/DesktopEditors/releases/download/v${finalAttrs.version}/euro-office-euro-office_${sourceVersion finalAttrs.version}_amd64.deb";
-        hash = "sha256-GBbEzV1YBrdXRow9xX7HbCOs0eoIUtRB5Q1qVJ0hfaE=";
+        hash = "sha256-ybeMOkUnYbYnWS6Va1auy/iNZIUnPMUlUyu99zzWYAM=";
       })
       // {
         # Hint for nix-update, only consider stable releases
