From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bezel: 1.0.0 -> 1.3.0
Date: Thu, 17 Dec 2026 11:55:06 +0000
Message-ID: <603651.patch.8c8a3b191f6a@nixpkgs.nixlore.dev>
In-Reply-To: <603651@nixpkgs.nixlore.dev>
References: <603651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603651/commits/8c8a3b191f6af5501b2c0cf95d0fbd1ba2515bcb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/bezel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/be/bezel/package.nix b/pkgs/by-name/be/bezel/package.nix
index 9d68a229fb84..c08dcaa03128 100644
--- a/pkgs/by-name/be/bezel/package.nix
+++ b/pkgs/by-name/be/bezel/package.nix
@@ -11,17 +11,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bezel";
-  version = "1.0.0";
+  version = "1.3.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Indra55";
     repo = "bezel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6pItHoEZCJi7Zo89HGzLNqNX+JzM69xBaZbuB3vrPDI=";
+    hash = "sha256-BZzApm1hYUggApIvyDr1RNhr/DtzPspGfpNE28v93Kc=";
   };
 
-  cargoHash = "sha256-pClznWnPGJyP2j4Pn8M7dwtBgUXrA42GYvT54YSzXWE=";
+  cargoHash = "sha256-MMbV2hlNCnKH2gIHZfALDlRRqk+DbyqosSPcGxHnxyU=";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ udev ];
