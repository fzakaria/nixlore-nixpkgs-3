From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_mirth:_0-unstable-2026-12-10_=E2=86=92_0-unstable-2?= =?utf-8?q?026-12-20?=
Date: Fri, 11 Dec 2026 03:56:29 +0000
Message-ID: <600614.patch.f8da21cdd899@nixpkgs.nixlore.dev>
In-Reply-To: <600614@nixpkgs.nixlore.dev>
References: <600614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600614/commits/f8da21cdd8997238ac40b528d34eb01f49403f08
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mirth/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mirth/package.nix b/pkgs/by-name/mi/mirth/package.nix
index 6529cfae47d2..7d5751ee6a51 100644
--- a/pkgs/by-name/mi/mirth/package.nix
+++ b/pkgs/by-name/mi/mirth/package.nix
@@ -9,8 +9,8 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mirth";
-  version = "0-unstable-2026-12-10";
-  gitRev = "89e64003358173b96496e0b0d34f8a31654bc7c0";
+  version = "0-unstable-2026-12-20";
+  gitRev = "e5f6f97b33bf8e6642c00d454571259f90eb9beb";
   __structuredAttrs = true;
 
   src = fetchzip {
@@ -19,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
       "https://github.com/mirth-lang/mirth/archive/${finalAttrs.gitRev}.zip"
       "https://git.sr.ht/~typeswitch/mirth/archive/${finalAttrs.gitRev}.tar.gz"
     ];
-    hash = "sha256-lN7lMUIIymz3g96dbv64ihgSjyD80hJdJRtIYQzNtNs=";
+    hash = "sha256-nq+tDtNZrD7j5hI2WsBwzIvpzbVwa82c9y+xA1zXpl4=";
   };
 
   postPatch = ''
