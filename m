From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] itgmaniaPackages.itg3encore: 0-unstable-2026-12-03 -> 0-unstable-2026-12-23
Date: Wed, 23 Dec 2026 10:23:04 +0000
Message-ID: <606343.patch.b12a5e45da7a@nixpkgs.nixlore.dev>
In-Reply-To: <606343@nixpkgs.nixlore.dev>
References: <606343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606343/commits/b12a5e45da7abb92bf024e33143edade9d5d89f5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/it/itgmania/themes/itg3encore.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/it/itgmania/themes/itg3encore.nix b/pkgs/by-name/it/itgmania/themes/itg3encore.nix
index 5043dc7411da..d2c4157a4bb3 100644
--- a/pkgs/by-name/it/itgmania/themes/itg3encore.nix
+++ b/pkgs/by-name/it/itgmania/themes/itg3encore.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "itg3encore";
-  version = "0-unstable-2026-12-03";
+  version = "0-unstable-2026-12-23";
 
   src = fetchFromGitHub {
     owner = "DarkBahamut162";
     repo = "itg3encore";
-    rev = "33fa0a7e9211cece3f8e753efd86f634ead0d1c6";
-    hash = "sha256-3HPaiw5hSdPH9i/aFMZE+KS2H+1LgYgH+xULUwH86NQ=";
+    rev = "211a254acf93c762a1747df2de9763278cd03f6f";
+    hash = "sha256-9V9AJdoD7UjKyyk7rnR7G0pp/H9iuqeo5XkvYcaXLNc=";
   };
 
   postInstall = ''
