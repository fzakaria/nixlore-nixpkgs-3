From: "Ricardson" <ricardsonwilliams@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] foot: 1.28.0 -> 1.29.0
Date: Sat, 19 Dec 2026 12:34:07 +0000
Message-ID: <604628.patch.18c359ca6ec9@nixpkgs.nixlore.dev>
In-Reply-To: <604628@nixpkgs.nixlore.dev>
References: <604628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604628/commits/18c359ca6ec921406b7a31cf15a8d77d1dcb0b0d
X-GitHub-Login: r1w1s1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/foot/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fo/foot/package.nix b/pkgs/by-name/fo/foot/package.nix
index 581df7b8ad00..684dfe1e9b2b 100644
--- a/pkgs/by-name/fo/foot/package.nix
+++ b/pkgs/by-name/fo/foot/package.nix
@@ -27,7 +27,7 @@
 }:
 
 let
-  version = "1.28.0";
+  version = "1.29.0";
 
   # build stimuli file for PGO build and the script to generate it
   # independently of the foot's build, so we can cache the result
@@ -103,7 +103,7 @@ stdenv.mkDerivation {
     owner = "dnkl";
     repo = "foot";
     tag = version;
-    hash = "sha256-CZlbQut5jM8/dWuLlJPDaLBykV7K5l/caB3DLQ94mG8=";
+    hash = "sha256-tMZU7IYbjIyi/MJ1ClDyktaCEcwK+QHoW2meGTzakq0=";
   };
 
   separateDebugInfo = true;
