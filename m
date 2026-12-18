From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atari800: 7.2.1 -> 7.3.1
Date: Fri, 18 Dec 2026 09:14:18 +0000
Message-ID: <604118.patch.bacb8b5feaf8@nixpkgs.nixlore.dev>
In-Reply-To: <604118@nixpkgs.nixlore.dev>
References: <604118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604118/commits/bacb8b5feaf82b59e2c0b29314806dd56fa76c9f
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/atari800/atari800/compare/ATARI800_7_2_1...ATARI800_7_3_1

Changelog: https://github.com/atari800/atari800/releases/tag/ATARI800_7_3_1
---
 pkgs/by-name/at/atari800/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/at/atari800/package.nix b/pkgs/by-name/at/atari800/package.nix
index c74a5a7bc102..b95100148bfe 100644
--- a/pkgs/by-name/at/atari800/package.nix
+++ b/pkgs/by-name/at/atari800/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "atari800";
-  version = "7.2.1";
+  version = "7.3.1";
 
   src = fetchFromGitHub {
     owner = "atari800";
     repo = "atari800";
     rev = "ATARI800_${lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
-    hash = "sha256-cDiEFPE9JPonLdlBcKWZ1FGDMAQwuVihYtshcd8bcyM=";
+    hash = "sha256-dbgyYwqqI/Uxp9AHkBbDn5jsubIR+iy2jo/1L4bSRdc=";
   };
 
   nativeBuildInputs = [
