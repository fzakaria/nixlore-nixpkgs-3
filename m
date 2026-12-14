From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] heatseeker: 1.10.1 -> 1.11.0
Date: Mon, 14 Dec 2026 04:10:57 +0000
Message-ID: <602177.patch.2b87bc9b809d@nixpkgs.nixlore.dev>
In-Reply-To: <602177@nixpkgs.nixlore.dev>
References: <602177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602177/commits/2b87bc9b809d1bebc26143b8010a229c77b03efc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/heatseeker/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/he/heatseeker/package.nix b/pkgs/by-name/he/heatseeker/package.nix
index 02f96084c509..85e968a1232d 100644
--- a/pkgs/by-name/he/heatseeker/package.nix
+++ b/pkgs/by-name/he/heatseeker/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "heatseeker";
-  version = "1.10.1";
+  version = "1.11.0";
 
   src = fetchFromGitHub {
     owner = "rschmitt";
     repo = "heatseeker";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yIFMwC7W/vn7HOAJ1+HGFzPq4k+KF7mqua0XZteDBRg=";
+    hash = "sha256-scfcDUy9hjF6KIbAW2ZRR5Mx3XQ/3rPmLPr1Pmkj5no=";
   };
 
-  cargoHash = "sha256-qBTHNArPgf/qrce6hP3GJ1f9NcJ5OmSokCs5IVtyJQQ=";
+  cargoHash = "sha256-+ylqylNadkUmyk2KWM08FRDBluJ96z+3a5qItg37zh0=";
 
   nativeBuildInputs = [ pkg-config ];
 
