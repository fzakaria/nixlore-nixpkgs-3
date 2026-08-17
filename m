From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prow: 0-unstable-2026-08-08 -> 0-unstable-2026-12-10
Date: Mon, 17 Aug 2026 05:17:58 +0000
Message-ID: <553526.patch.c3da095ddf68@nixpkgs.nixlore.dev>
In-Reply-To: <553526@nixpkgs.nixlore.dev>
References: <553526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553526/commits/c3da095ddf68b77f044d463504722137761bc765
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prow/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pr/prow/package.nix b/pkgs/by-name/pr/prow/package.nix
index 560b0949c634..ef971477c88f 100644
--- a/pkgs/by-name/pr/prow/package.nix
+++ b/pkgs/by-name/pr/prow/package.nix
@@ -8,18 +8,18 @@
 
 buildGoModule rec {
   pname = "prow";
-  version = "0-unstable-2026-08-08";
-  rev = "d06078952878afaf40df8696be3199ecc85e4837";
+  version = "0-unstable-2026-12-10";
+  rev = "6e8f2cf1a5987fa09416b26b560c55a5d86408a4";
 
   src = fetchFromGitHub {
     inherit rev;
 
     owner = "kubernetes-sigs";
     repo = "prow";
-    hash = "sha256-9RKtVIOrx08ZZWPZDH6sB7/KeLIr2kcpuBxZcBdCgSg=";
+    hash = "sha256-yYOy+aymS6sV/OEy4TkcziM9WUkI7h2yw9AjUoSUTS8=";
   };
 
-  vendorHash = "sha256-T0j9jkxussq1JzsiRjvBSrho+pmn+8KlsImI2hZWlyM=";
+  vendorHash = "sha256-a5eMxX3Ascs3UEvPeCyifRCHO9SxM+mN/NAj4iKQjQc=";
 
   # doCheck = false;
 
