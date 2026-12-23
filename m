From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onlykey: 6.0.0 -> 6.0.1
Date: Wed, 23 Dec 2026 11:58:28 +0000
Message-ID: <606378.patch.01cf7f611093@nixpkgs.nixlore.dev>
In-Reply-To: <606378@nixpkgs.nixlore.dev>
References: <606378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606378/commits/01cf7f6110930e7cba0f7662f6189cbd7f034a30
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223115828.yWOOmOb25xds5ps9_WnApW5x1KFWYsi-Q3c9iT6luBI@z>

---
 pkgs/by-name/on/onlykey/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/on/onlykey/package.nix b/pkgs/by-name/on/onlykey/package.nix
index 617b2daa29e6..1a39f921da49 100644
--- a/pkgs/by-name/on/onlykey/package.nix
+++ b/pkgs/by-name/on/onlykey/package.nix
@@ -10,16 +10,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "onlykey";
-  version = "6.0.0";
+  version = "6.0.1";
 
   src = fetchFromGitHub {
     owner = "trustcrypto";
     repo = "OnlyKey-App";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VDavGZ4abY00BALcYirTQQTkGgZ4A6j89Pmn9Wahn7I=";
+    hash = "sha256-aFUlDOXtbJ3RzjBNGsXW3gq8sDNgxWniDupYkWWc1aA=";
   };
 
-  npmDepsHash = "sha256-jOyolgwz+yCjvQ1uCiZC6oRbsoqQXzxKbJLgl3Un87s=";
+  npmDepsHash = "sha256-duaKgeP0I4djUud85EqyxJzop4rPPkZ3brAVR2zWdNs=";
 
   # when installing packages, nw tries to download nwjs in its postInstall
   # script. The native toolchain (esbuild, rollup, tailwind oxide) ships
