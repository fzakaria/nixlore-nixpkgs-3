From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anyzls: 2026_11_12 -> 2026_12_29
Date: Wed, 30 Dec 2026 23:28:42 +0000
Message-ID: <609613.patch.445876c110b4@nixpkgs.nixlore.dev>
In-Reply-To: <609613@nixpkgs.nixlore.dev>
References: <609613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609613/commits/445876c110b47008f8553703f41ed3eed677c3a3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230232842.QRxVNA3qPNTMTBpamGkl1mXrFttLJvSvYYJeu0GfwdE@z>

---
 pkgs/by-name/an/anyzig/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/anyzig/package.nix b/pkgs/by-name/an/anyzig/package.nix
index 76636ad561a5..50f36fe49367 100644
--- a/pkgs/by-name/an/anyzig/package.nix
+++ b/pkgs/by-name/an/anyzig/package.nix
@@ -13,7 +13,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "any${anyzigExe}";
-  version = "2026_11_12";
+  version = "2026_12_29";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "marler8997";
     repo = "anyzig";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-THFys3LpRGtp4Al6nWj+JgIC19mMeQ1Ug9oJDJ0oKE4=";
+    hash = "sha256-EpsmGinRIMjq5qEItuCeyXaWnQRTrbap74XAjV3cZLA=";
   };
 
   nativeBuildInputs = [ zig ];
