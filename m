From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] magic-vlsi: 8.3.711 -> 8.3.715
Date: Sat, 19 Dec 2026 09:40:25 +0000
Message-ID: <604580.patch.f33a3b126de0@nixpkgs.nixlore.dev>
In-Reply-To: <604580@nixpkgs.nixlore.dev>
References: <604580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604580/commits/f33a3b126de05786153c9d20772f3acba2b5a148
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/magic-vlsi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/magic-vlsi/package.nix b/pkgs/by-name/ma/magic-vlsi/package.nix
index dd33f83adf83..45c4a91351a8 100644
--- a/pkgs/by-name/ma/magic-vlsi/package.nix
+++ b/pkgs/by-name/ma/magic-vlsi/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "magic-vlsi";
-  version = "8.3.711";
+  version = "8.3.715";
 
   src = fetchFromGitHub {
     owner = "RTimothyEdwards";
     repo = "magic";
     tag = finalAttrs.version;
-    hash = "sha256-h/esrGOdDu+7U+/QU0AM3GrBXr7rSVCu2W8a1zr5RkA=";
+    hash = "sha256-Op8hwCuvsqzz5OtIJWTjqBsMmHGhWeCTeCcJjFjAAxo=";
   };
 
   hardeningDisable = [ "fortify" ];
