From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/5]_gopass:_1.17.8_=E2=86=92_1.18.0?=
Date: Sat, 19 Dec 2026 10:07:37 +0000
Message-ID: <604593.patch.b2c6e8ed89e9@nixpkgs.nixlore.dev>
In-Reply-To: <604593@nixpkgs.nixlore.dev>
References: <604593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604593/commits/b2c6e8ed89e95ea0a0463e8720d6aa997295959f
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopass/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gopass/package.nix b/pkgs/by-name/go/gopass/package.nix
index 61f14d396411..a2db1b9f499a 100644
--- a/pkgs/by-name/go/gopass/package.nix
+++ b/pkgs/by-name/go/gopass/package.nix
@@ -28,7 +28,7 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "gopass";
-  version = "1.17.8";
+  version = "1.18.0";
 
   nativeBuildInputs = [
     installShellFiles
@@ -39,10 +39,10 @@ buildGoModule (finalAttrs: {
     owner = "gopasspw";
     repo = "gopass";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TLkfk6H+FsSO2bd9VfZmRfs2vgJ4D1f5C78p1rx7+lg=";
+    hash = "sha256-m3UMelvk/jrGix/PV5T8B1KWIDZCjSEoDOdNomXuGas=";
   };
 
-  vendorHash = "sha256-nkNICMrvwe01+G/limP4rzn9ic//gy7eHcjtorfT4nk=";
+  vendorHash = "sha256-15uf0GnSDuQffnh97DqyWWYmH0W+5lpscld9KkBFyes=";
 
   subPackages = [ "." ];
 
