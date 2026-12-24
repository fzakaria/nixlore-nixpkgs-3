From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vgmtools: 0.1-unstable-2026-11-08 -> 0.1-unstable-2026-12-23
Date: Thu, 24 Dec 2026 13:56:43 +0000
Message-ID: <606929.patch.00e9451e954e@nixpkgs.nixlore.dev>
In-Reply-To: <606929@nixpkgs.nixlore.dev>
References: <606929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606929/commits/00e9451e954ec026a45ff622474d25fcfd6972a8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vg/vgmtools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vg/vgmtools/package.nix b/pkgs/by-name/vg/vgmtools/package.nix
index 349bddb68db4..c507c11a934c 100644
--- a/pkgs/by-name/vg/vgmtools/package.nix
+++ b/pkgs/by-name/vg/vgmtools/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "vgmtools";
-  version = "0.1-unstable-2026-11-08";
+  version = "0.1-unstable-2026-12-23";
 
   src = fetchFromGitHub {
     owner = "vgmrips";
     repo = "vgmtools";
-    rev = "e566f95562ec49d8217c727e914313bf3fdcb08f";
-    hash = "sha256-hB6WyJcegPad9QEgLzJdTgtaX1uCXzbeQAzOVaODSKM=";
+    rev = "a5ac11df71c8bef6410eb1277347489b833a5cb3";
+    hash = "sha256-HdDvpcWfp5zvVOOMdkFNVaNQaOULd5E1EjBW3y2h/5U=";
   };
 
   nativeBuildInputs = [
