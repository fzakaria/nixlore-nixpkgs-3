From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_edn-c:_1.12.0_=E2=86=92_1.12.2?=
Date: Sat, 05 Dec 2026 13:53:58 +0000
Message-ID: <597937.patch.58011739c5d8@nixpkgs.nixlore.dev>
In-Reply-To: <597937@nixpkgs.nixlore.dev>
References: <597937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597937/commits/58011739c5d806b80ebcc37d95884380479beca5
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edn-c/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ed/edn-c/package.nix b/pkgs/by-name/ed/edn-c/package.nix
index 965ef9dd298a..512a50053228 100644
--- a/pkgs/by-name/ed/edn-c/package.nix
+++ b/pkgs/by-name/ed/edn-c/package.nix
@@ -10,14 +10,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "edn.c";
-  version = "1.12.0";
+  version = "1.12.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "DotFox";
     repo = "edn.c";
     tag = finalAttrs.version;
-    hash = "sha256-CWVgBXIC7vWN/7oow+ueC7JTjhwk9uYTvnS3huyyw4k=";
+    hash = "sha256-+ASQHUahplIQfeHZqBVVTc0QQ0pcd8dbEUkiR1KSgVA=";
   };
 
   strictDeps = true;
