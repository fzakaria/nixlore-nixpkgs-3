From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] starlark: 0-unstable-2026-12-16 -> 0-unstable-2026-12-21
Date: Tue, 29 Dec 2026 14:03:50 +0000
Message-ID: <608942.patch.5292c0571962@nixpkgs.nixlore.dev>
In-Reply-To: <608942@nixpkgs.nixlore.dev>
References: <608942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608942/commits/5292c0571962d548e7f06a4761afc74139a97236
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/starlark/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/starlark/package.nix b/pkgs/by-name/st/starlark/package.nix
index bbe6803e9210..c305654e23cb 100644
--- a/pkgs/by-name/st/starlark/package.nix
+++ b/pkgs/by-name/st/starlark/package.nix
@@ -6,13 +6,13 @@
 }:
 buildGoModule {
   pname = "starlark";
-  version = "0-unstable-2026-12-16";
+  version = "0-unstable-2026-12-21";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "starlark-go";
-    rev = "a2370b75088eb24f0c159e43f64ef2c97b9dabc9";
-    hash = "sha256-/dMKUII+xw7zkSZucU0HBmKr7k+6yjaSGtweKxPJ0dg=";
+    rev = "43101ead1d420771b388e18392e3fede3a16df0f";
+    hash = "sha256-YZRxtKcwfJBCGxWJsEJQ7NBegCSsfNGNGzqE+vNBgb0=";
   };
 
   vendorHash = "sha256-Ejw5f5ulEcLHm4WYKatwA7FZ9lfdqZTOE3SdkaK6jYE=";
