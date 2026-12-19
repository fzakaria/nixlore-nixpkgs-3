From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/5]_gopass-jsonapi:_1.17.8_=E2=86=92_1.18.0?=
Date: Sat, 19 Dec 2026 10:07:38 +0000
Message-ID: <604593.patch.f07a569aa4c8@nixpkgs.nixlore.dev>
In-Reply-To: <604593@nixpkgs.nixlore.dev>
References: <604593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604593/commits/f07a569aa4c8d3e790024f06b0ab2ef7a6959cac
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopass-jsonapi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gopass-jsonapi/package.nix b/pkgs/by-name/go/gopass-jsonapi/package.nix
index bd63f617876d..3b6400ac3f1b 100644
--- a/pkgs/by-name/go/gopass-jsonapi/package.nix
+++ b/pkgs/by-name/go/gopass-jsonapi/package.nix
@@ -25,16 +25,16 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "gopass-jsonapi";
-  version = "1.17.8";
+  version = "1.18.0";
 
   src = fetchFromGitHub {
     owner = "gopasspw";
     repo = "gopass-jsonapi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zTgwuOxKdNrQI2HC9/41oYCQ72Go4fOAgc4ZNGpjGwQ=";
+    hash = "sha256-8Ey027s0Er8i4RkLR4Gs+XcxH+Inz/FBzQ2LENiUc9k=";
   };
 
-  vendorHash = "sha256-pSLwa63rcdW5H+5vuS5NSdBi3ILx8ZEhr6sfxp2RLvs=";
+  vendorHash = "sha256-T4xewjq/3fpHPR4MTkeNgrzlHbk89TNnh4uYCLG1bH0=";
 
   subPackages = [ "." ];
 
