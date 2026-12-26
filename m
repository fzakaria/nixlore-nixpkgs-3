From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-cranky: 0.3.0 -> 0.4.1
Date: Sat, 26 Dec 2026 04:10:05 +0000
Message-ID: <607500.patch.8d5e6c048bb9@nixpkgs.nixlore.dev>
In-Reply-To: <607500@nixpkgs.nixlore.dev>
References: <607500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607500/commits/8d5e6c048bb9cf55b791c9cf2e466cb828dbca55
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-cranky/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-cranky/package.nix b/pkgs/by-name/ca/cargo-cranky/package.nix
index 1b8dca6d1caf..d2736df11615 100644
--- a/pkgs/by-name/ca/cargo-cranky/package.nix
+++ b/pkgs/by-name/ca/cargo-cranky/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-cranky";
-  version = "0.3.0";
+  version = "0.4.1";
 
   src = fetchFromGitHub {
     owner = "ericseppanen";
     repo = "cargo-cranky";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3ARl3z+2nz05UaKf8ChN6mvPY2qMjUNxGnGJ1P0xkas=";
+    hash = "sha256-dQUgox8TypYxQEIpvNuH4Vv85QGxTqEjXUh3JmXXomg=";
   };
 
-  cargoHash = "sha256-m9n2YyrMpuz/X/kvHgn+g4w9/Pg+n6VnnfwjaOnyPvY=";
+  cargoHash = "sha256-dRoLROlkh+9nIWPHhHbCSkUIM/8RbJVyu+07bS3erTA=";
 
   passthru.updateScript = nix-update-script { };
 
