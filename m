From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clink: 2024.12.07-unstable-2026-10-18 -> 2024.12.07-unstable-2026-12-26
Date: Thu, 31 Dec 2026 22:36:35 +0000
Message-ID: <609974.patch.a1f3d1e326ea@nixpkgs.nixlore.dev>
In-Reply-To: <609974@nixpkgs.nixlore.dev>
References: <609974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609974/commits/a1f3d1e326eada7d0fd4b1798f9533821c53d56a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clink/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clink/package.nix b/pkgs/by-name/cl/clink/package.nix
index 8e7d54a6dca8..b90869ebac48 100644
--- a/pkgs/by-name/cl/clink/package.nix
+++ b/pkgs/by-name/cl/clink/package.nix
@@ -17,15 +17,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "clink";
-  version = "2024.12.07-unstable-2026-10-18";
+  version = "2024.12.07-unstable-2026-12-26";
   strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Smattr";
     repo = "clink";
-    rev = "97ca7d205e4c470bf6676ac2ab464536ab022fd6";
-    hash = "sha256-OAbCD1g4xbeaf+EOisz+BVp8kwLEiGl/3egeRKtJBNo=";
+    rev = "5ac28569813d0c3270908d95ec4a3f92f905a3d3";
+    hash = "sha256-6A1kyYFZa75QpTPBV/+TsZeA5o0T43omXxfqI772mfI=";
     fetchSubmodules = true;
   };
 
