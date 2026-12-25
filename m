From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] heatseeker: 1.11.0 -> 1.11.1
Date: Fri, 25 Dec 2026 17:27:55 +0000
Message-ID: <607312.patch.6e230bf2a774@nixpkgs.nixlore.dev>
In-Reply-To: <607312@nixpkgs.nixlore.dev>
References: <607312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607312/commits/6e230bf2a774c65a0273e2e8e71e2a870450c96e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/heatseeker/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/he/heatseeker/package.nix b/pkgs/by-name/he/heatseeker/package.nix
index 85e968a1232d..43c3aa09ac73 100644
--- a/pkgs/by-name/he/heatseeker/package.nix
+++ b/pkgs/by-name/he/heatseeker/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "heatseeker";
-  version = "1.11.0";
+  version = "1.11.1";
 
   src = fetchFromGitHub {
     owner = "rschmitt";
     repo = "heatseeker";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-scfcDUy9hjF6KIbAW2ZRR5Mx3XQ/3rPmLPr1Pmkj5no=";
+    hash = "sha256-m+g7izEirJXzkcFp8ECQfoU9BDaMZ+94h+v9P7ITf3s=";
   };
 
-  cargoHash = "sha256-+ylqylNadkUmyk2KWM08FRDBluJ96z+3a5qItg37zh0=";
+  cargoHash = "sha256-vrwCtZmMuKEXXQMDA7uCJrtVv2K4mUZDLdBkAWcTILk=";
 
   nativeBuildInputs = [ pkg-config ];
 
