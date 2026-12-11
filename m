From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_mirth:_0-unstable-2026-11-20_=E2=86=92_0-unstable-2?= =?utf-8?q?026-12-10?=
Date: Fri, 11 Dec 2026 03:56:28 +0000
Message-ID: <600614.patch.1d1ea26a94e2@nixpkgs.nixlore.dev>
In-Reply-To: <600614@nixpkgs.nixlore.dev>
References: <600614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600614/commits/1d1ea26a94e2af3501ca00498664e8aaca12d084
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211035628.T3h_OpqV-Rv7ivy7gkFznrhFwTw13qjB4VpuQ9uUkdA@z>

---
 pkgs/by-name/mi/mirth/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mirth/package.nix b/pkgs/by-name/mi/mirth/package.nix
index 2286e0ce8447..6529cfae47d2 100644
--- a/pkgs/by-name/mi/mirth/package.nix
+++ b/pkgs/by-name/mi/mirth/package.nix
@@ -9,8 +9,8 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mirth";
-  version = "0-unstable-2026-11-20";
-  gitRev = "3f0d776de0edec4737ba144ed35f7f3c6a6f5383";
+  version = "0-unstable-2026-12-10";
+  gitRev = "89e64003358173b96496e0b0d34f8a31654bc7c0";
   __structuredAttrs = true;
 
   src = fetchzip {
@@ -19,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
       "https://github.com/mirth-lang/mirth/archive/${finalAttrs.gitRev}.zip"
       "https://git.sr.ht/~typeswitch/mirth/archive/${finalAttrs.gitRev}.tar.gz"
     ];
-    hash = "sha256-/zUNDjZn9d0qGJNmIDCLGJrMojD223xfa6o27iJJUck=";
+    hash = "sha256-lN7lMUIIymz3g96dbv64ihgSjyD80hJdJRtIYQzNtNs=";
   };
 
   postPatch = ''
