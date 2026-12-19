From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cubeb: 0-unstable-2026-12-03 -> 0-unstable-2026-12-10
Date: Sat, 19 Dec 2026 01:49:04 +0000
Message-ID: <604473.patch.514206432402@nixpkgs.nixlore.dev>
In-Reply-To: <604473@nixpkgs.nixlore.dev>
References: <604473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604473/commits/514206432402d777b0018d4b3114c62d6a3134fc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cubeb/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cu/cubeb/package.nix b/pkgs/by-name/cu/cubeb/package.nix
index 243821947e3d..0170ed9e7972 100644
--- a/pkgs/by-name/cu/cubeb/package.nix
+++ b/pkgs/by-name/cu/cubeb/package.nix
@@ -24,13 +24,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cubeb";
-  version = "0-unstable-2026-12-03";
+  version = "0-unstable-2026-12-10";
 
   src = fetchFromGitHub {
     owner = "mozilla";
     repo = "cubeb";
-    rev = "0f20bf772686988f1504888b63e4ce8e9ce8c970";
-    hash = "sha256-Jx+Xx4jlFCLVllUtaAWNuCITae5uFYhA6vhdF6rPH3w=";
+    rev = "a68c2574424a06f2058936b3e9aaca0c6cc655d3";
+    hash = "sha256-0Fe3zyAlZyuPEaVmxfgTRYndFnwOVhgHIsOv8cpGAuk=";
   };
 
   outputs = [
