From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spoofdpi: 1.2.1 -> 1.8.2
Date: Thu, 02 Apr 2026 20:07:44 +0000
Message-ID: <506113.patch.6f82f3eb2a50@nixpkgs.nixlore.dev>
In-Reply-To: <506113@nixpkgs.nixlore.dev>
References: <506113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506113/commits/6f82f3eb2a50f900ac4252abcde6beb4fc7a6337
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spoofdpi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spoofdpi/package.nix b/pkgs/by-name/sp/spoofdpi/package.nix
index d2769cc510c0..eb9821e1e813 100644
--- a/pkgs/by-name/sp/spoofdpi/package.nix
+++ b/pkgs/by-name/sp/spoofdpi/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "SpoofDPI";
-  version = "1.2.1";
+  version = "1.8.2";
 
   src = fetchFromGitHub {
     owner = "xvzc";
     repo = "SpoofDPI";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ybSrJzlC2lNAsUMS+3mwadGcrAN0YV0UF/Huua+2G68=";
+    hash = "sha256-fLYi67d6+nQM8PDFtIooRbSlQO9pyiPgrQduPNRHus0=";
   };
 
-  vendorHash = "sha256-FcepbOIB3CvHmTPiGWXukPg41uueQQYdZeVKmzjRuwA=";
+  vendorHash = "sha256-mncO0J2jJU2DsYWxGSYupjzKD2PrZRLZMTrk7LSvbOE=";
 
   meta = {
     homepage = "https://github.com/xvzc/SpoofDPI";
