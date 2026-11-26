From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] pa-notify: 1.6.1 -> 1.6.3
Date: Thu, 26 Nov 2026 14:42:05 +0000
Message-ID: <593662.patch.4b844c2cf7e0@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/4b844c2cf7e0d9d553446899ad56bc5861622785
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144205.iKidrknN8qvZ4sztiHg3O1lGwG4_df7_htR1yTZJB7k@z>

---
 pkgs/by-name/pa/pa-notify/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/pa-notify/package.nix b/pkgs/by-name/pa/pa-notify/package.nix
index f01d07992623..f6cdd2cee44d 100644
--- a/pkgs/by-name/pa/pa-notify/package.nix
+++ b/pkgs/by-name/pa/pa-notify/package.nix
@@ -11,13 +11,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "pa-notify";
-  version = "1.6.1";
+  version = "1.6.3";
 
   src = fetchFromGitHub {
     owner = "ikrivosheev";
     repo = "pa-notify";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-8wWRW92UyYQOHlE8WK6NR6xQ6qtrwPIakr0Df+dvzm0=";
+    hash = "sha256-gFF4DdQc/B6RyPe8M3p9gL/cdjF9gv2Lvn7Wpy0KwFk=";
   };
 
   nativeBuildInputs = [
