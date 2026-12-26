From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] euro-office-desktopeditors: 9.3.8 -> 9.3.10
Date: Sat, 26 Dec 2026 18:08:21 +0000
Message-ID: <607715.patch.1b281684d9ee@nixpkgs.nixlore.dev>
In-Reply-To: <607715@nixpkgs.nixlore.dev>
References: <607715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607715/commits/1b281684d9ee226c3fff68a021d5953a5e9fd6f2
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Euro-Office/DesktopEditors/compare/refs/tags/v9.3.8...v9.3.10

Changelog: https://github.com/Euro-Office/DesktopEditors/blob/v9.3.10/CHANGELOG.md

Assisted-by: OpenCode (DeepSeek V4.1 Flash 1214)
---
 pkgs/by-name/eu/euro-office-desktopeditors/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/eu/euro-office-desktopeditors/package.nix b/pkgs/by-name/eu/euro-office-desktopeditors/package.nix
index 04709cff0eee..92e4400fadc3 100644
--- a/pkgs/by-name/eu/euro-office-desktopeditors/package.nix
+++ b/pkgs/by-name/eu/euro-office-desktopeditors/package.nix
@@ -87,11 +87,11 @@ let
 
   derivation = stdenv.mkDerivation (finalAttrs: {
     pname = "euro-office-desktopeditors";
-    version = "9.3.8";
+    version = "9.3.10";
     src =
       (fetchurl {
         url = "https://github.com/Euro-Office/DesktopEditors/releases/download/v${finalAttrs.version}/euro-office-euro-office_${sourceVersion finalAttrs.version}_amd64.deb";
-        hash = "sha256-GBbEzV1YBrdXRow9xX7HbCOs0eoIUtRB5Q1qVJ0hfaE=";
+        hash = "sha256-3DNddXnW1KAcK1Xpq7zxTimrSBCx+Fevjlekou5K6ys=";
       })
       // {
         # Hint for nix-update, only consider stable releases
