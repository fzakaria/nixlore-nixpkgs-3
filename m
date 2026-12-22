From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scooter: 0.10.0 -> 0.11.0
Date: Tue, 22 Dec 2026 19:28:44 +0000
Message-ID: <606083.patch.e3edf210c7d3@nixpkgs.nixlore.dev>
In-Reply-To: <606083@nixpkgs.nixlore.dev>
References: <606083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606083/commits/e3edf210c7d344dc7d21fa6bc927be55b02c68ea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222192844.yPbRyIz_3patF_QgaInC70ROJdK2ecEJTbaSYWljMzk@z>

---
 pkgs/by-name/sc/scooter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sc/scooter/package.nix b/pkgs/by-name/sc/scooter/package.nix
index 20ac59c0fbc0..58b07b438d54 100644
--- a/pkgs/by-name/sc/scooter/package.nix
+++ b/pkgs/by-name/sc/scooter/package.nix
@@ -9,7 +9,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "scooter";
-  version = "0.10.0";
+  version = "0.11.0";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "thomasschafer";
     repo = "scooter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cUnHwwJHi/m/xm8fMMmdm4IkcC648BHPzK/QvKadz5o=";
+    hash = "sha256-AMxrWdI5aRO+5d6q5I3YDepSxLhn+0FCbHqxDOuP93k=";
   };
 
-  cargoHash = "sha256-ktrGw48yzcjqbNgK48iPjYZMsUEPrXvyWMVS62Xt1rA=";
+  cargoHash = "sha256-RImX8dz/hjT0sStkkiG3fTLRyheqJSI0p6IBWiL9A54=";
 
   nativeBuildInputs = [ pkg-config ];
 
