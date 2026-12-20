From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bbrew: 2.3.2 -> 2.4.0
Date: Sun, 20 Dec 2026 11:59:16 +0000
Message-ID: <605045.patch.f15293eed734@nixpkgs.nixlore.dev>
In-Reply-To: <605045@nixpkgs.nixlore.dev>
References: <605045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605045/commits/f15293eed73498783927d3cd2d99d58d98c0b2b8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bb/bbrew/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bb/bbrew/package.nix b/pkgs/by-name/bb/bbrew/package.nix
index d65b9dc3740b..54878badf6c7 100644
--- a/pkgs/by-name/bb/bbrew/package.nix
+++ b/pkgs/by-name/bb/bbrew/package.nix
@@ -8,14 +8,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "bbrew";
-  version = "2.3.2";
+  version = "2.4.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Valkyrie00";
     repo = "bold-brew";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-auHOKirhRtrYCaKqWeOgRVI+zzVIEGhkkuO290Zh3SA=";
+    hash = "sha256-8TX4WaVBVGxovH+xLg1LrIbSiIzWIc0UwSnJp3KpD34=";
   };
 
   vendorHash = "sha256-5gFyfyerRKfq0uGkyIJ1W4XLhyRR5qPyhc/f2Y2skrI=";
