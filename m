From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bsnes-hd: 10.6-unstable-2024-10-21 -> 10.6-unstable-2025-12-05
Date: Mon, 14 Dec 2026 07:08:35 +0000
Message-ID: <602225.patch.5d38ef3b5ab4@nixpkgs.nixlore.dev>
In-Reply-To: <602225@nixpkgs.nixlore.dev>
References: <602225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602225/commits/5d38ef3b5ab4d558851d67e3ffa650a33def4de6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bs/bsnes-hd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bs/bsnes-hd/package.nix b/pkgs/by-name/bs/bsnes-hd/package.nix
index 96001f4c3668..276e56b1f626 100644
--- a/pkgs/by-name/bs/bsnes-hd/package.nix
+++ b/pkgs/by-name/bs/bsnes-hd/package.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation {
   pname = "bsnes-hd";
-  version = "10.6-unstable-2024-10-21";
+  version = "10.6-unstable-2025-12-05";
 
   src = fetchFromGitHub {
     owner = "DerKoun";
     repo = "bsnes-hd";
-    rev = "0bb7b8645e22ea2476cabd58f32e987b14686601";
-    hash = "sha256-YzWSZMn6v5hWIHnp6KmmpevCsf35Vi2BCcmFMnrFPH0=";
+    rev = "fc26b25ea236f0f877f0265d2a2c37dfd93dfde9";
+    hash = "sha256-Bim8N3rkGNnHQhaA+wVALSM3ZBBTk0Zt9xct5qVnXzM=";
   };
 
   patches = [
