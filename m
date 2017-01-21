From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@higgsboson.tk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] heatseeker: 1.4.0 -> 1.5.0
Date: Sat, 21 Jan 2017 18:06:48 +0000
Message-ID: <22021.patch.0286c97bc41e@nixpkgs.nixlore.dev>
In-Reply-To: <22021@nixpkgs.nixlore.dev>
References: <22021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22021/commits/0286c97bc41e44d0a1adcbf6692f6837b8e8d0f4
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/heatseeker/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/heatseeker/default.nix b/pkgs/tools/misc/heatseeker/default.nix
index 20f199ae73f9..703c83086895 100644
--- a/pkgs/tools/misc/heatseeker/default.nix
+++ b/pkgs/tools/misc/heatseeker/default.nix
@@ -4,15 +4,15 @@ with rustPlatform;
 
 buildRustPackage rec {
   name = "heatseeker-${version}";
-  version = "1.4.0";
+  version = "1.5.0";
 
-  depsSha256 = "1acimdkl6ra9jlyiydzzd6ccdygr5is2xf9gw8i45xzh0xnsq226";
+  depsSha256 = "0rv622rli3prsk6vizv9xw50mf5ihb4an9v72rcb7fcxyvh66qnj";
 
   src = fetchFromGitHub {
     owner = "rschmitt";
     repo = "heatseeker";
     rev = "v${version}";
-    sha256 = "1v2p6l4bdmvn9jggb12p0j5ajjvnbcdjsiavlcqiijz2w8wcdgs8";
+    sha256 = "0h6ny0wdrqm583b36393xwsh8wlwhl8ddyjxcgk84p7lyabj9zky";
   };
 
   # some tests require a tty, this variable turns them off for Travis CI,
