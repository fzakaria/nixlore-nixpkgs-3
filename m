From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/3]_edn:_1.12.2_=E2=86=92_1.12.3?=
Date: Wed, 30 Dec 2026 06:01:15 +0000
Message-ID: <609301.patch.96e9fb496f7b@nixpkgs.nixlore.dev>
In-Reply-To: <609301@nixpkgs.nixlore.dev>
References: <609301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609301/commits/96e9fb496f7be101c5a1abd7c351efe530fb9d7a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b77abb4a593b25bde63b8740363640bfa0993dd5)
---
 pkgs/by-name/ed/edn-c/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ed/edn-c/package.nix b/pkgs/by-name/ed/edn-c/package.nix
index 453407c0e35e..b84d127ce46b 100644
--- a/pkgs/by-name/ed/edn-c/package.nix
+++ b/pkgs/by-name/ed/edn-c/package.nix
@@ -10,14 +10,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "edn.c";
-  version = "1.12.2";
+  version = "1.12.3";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "DotFox";
     repo = "edn.c";
     tag = finalAttrs.version;
-    hash = "sha256-+ASQHUahplIQfeHZqBVVTc0QQ0pcd8dbEUkiR1KSgVA=";
+    hash = "sha256-YP8ZoTjjRocyaXXR9KA4PNzNn79jd61PRbjrwlaYCXk=";
   };
 
   strictDeps = true;
