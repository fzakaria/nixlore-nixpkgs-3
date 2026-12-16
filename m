From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aurelia: 0.5.8 -> 0.6.0
Date: Wed, 16 Dec 2026 01:59:44 +0000
Message-ID: <603028.patch.02dbec29a2a8@nixpkgs.nixlore.dev>
In-Reply-To: <603028@nixpkgs.nixlore.dev>
References: <603028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603028/commits/02dbec29a2a88ca145a09be4580085ad4cbedaa1
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216015944.8xn8WQFJ2XBYjzeJQ1l3tysPfzLG8YEzsBuTf87nWSc@z>

https://github.com/Drackrath/Aurelia/releases/tag/v0.6.0
https://github.com/Drackrath/Aurelia/compare/v0.5.8...v0.6.0
---
 pkgs/by-name/au/aurelia/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/au/aurelia/package.nix b/pkgs/by-name/au/aurelia/package.nix
index 61a0c4c9c525..438090cf8bb9 100644
--- a/pkgs/by-name/au/aurelia/package.nix
+++ b/pkgs/by-name/au/aurelia/package.nix
@@ -15,7 +15,7 @@
 
 rustPackages_1_100.rustPlatform.buildRustPackage (finalAttrs: {
   pname = "aurelia";
-  version = "0.5.8";
+  version = "0.6.0";
 
   __structuredAttrs = true;
 
@@ -23,7 +23,7 @@ rustPackages_1_100.rustPlatform.buildRustPackage (finalAttrs: {
     owner = "Drackrath";
     repo = "Aurelia";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-I38yMaHmzlpRcjJfTh2a1VUkvvA2Zqfjjs8KiJXvOeU=";
+    hash = "sha256-ZPgu8AWo11PXaxb734FWBAL9q3l6VOgHs8dDEFsHSAw=";
   };
 
   nativeBuildInputs = [ pkg-config ];
@@ -34,7 +34,7 @@ rustPackages_1_100.rustPlatform.buildRustPackage (finalAttrs: {
     xz
   ];
 
-  cargoHash = "sha256-hbOwKdSpLnkVuO/lzW+xvk2r3nFiRejNNQtUbl2FAU4=";
+  cargoHash = "sha256-OtrGVE/RHzVBF0/wpMEfv43gSD4EMLdznzcyDNADr40=";
 
   nativeCheckInputs = [
     cacert
