From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtlcss: 4.1.0 -> 4.7.0
Date: Sat, 02 Jan 2027 02:40:38 +0000
Message-ID: <610401.patch.0977bf66913c@nixpkgs.nixlore.dev>
In-Reply-To: <610401@nixpkgs.nixlore.dev>
References: <610401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610401/commits/0977bf66913c6798106c9d96ef9d6b19fe8a8a6b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rtlcss/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rt/rtlcss/package.nix b/pkgs/by-name/rt/rtlcss/package.nix
index 9bec84c85389..f3a2032b3333 100644
--- a/pkgs/by-name/rt/rtlcss/package.nix
+++ b/pkgs/by-name/rt/rtlcss/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "rtlcss";
-  version = "4.1.0";
+  version = "4.7.0";
 
   src = fetchFromGitHub {
     owner = "MohammadYounes";
     repo = "rtlcss";
     rev = "v${version}";
-    hash = "sha256-KdAf7jzt8o/YEzT/bLCXj546HX0oC90kr44u3p3qv/k=";
+    hash = "sha256-nzvwsl/7FXPJNtvGwVpzD3ghmbkjF1bOsNzqfsDd+Xk=";
   };
 
-  npmDepsHash = "sha256-ghVgvw55w7T9WxokYtlFSgCfGvcOxFzm2wQIFi+6uBY=";
+  npmDepsHash = "sha256-3E2jskrFBM9+m/wmk4lt0wvuj0f+fncST5vt2BN3Ths=";
 
   dontNpmBuild = true;
 
