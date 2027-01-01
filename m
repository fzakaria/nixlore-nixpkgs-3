From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] noto-fonts-color-emoji: 2.051 -> 2.051-unstable-2026-09-24
Date: Fri, 01 Jan 2027 13:15:18 +0000
Message-ID: <610144.patch.d08d22fb31bf@nixpkgs.nixlore.dev>
In-Reply-To: <610144@nixpkgs.nixlore.dev>
References: <610144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610144/commits/d08d22fb31bfd33a213f5c3faebce7aa39e69239
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/noto-fonts-color-emoji/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/no/noto-fonts-color-emoji/package.nix b/pkgs/by-name/no/noto-fonts-color-emoji/package.nix
index 7b45fff70a07..b9944a201c3e 100644
--- a/pkgs/by-name/no/noto-fonts-color-emoji/package.nix
+++ b/pkgs/by-name/no/noto-fonts-color-emoji/package.nix
@@ -13,15 +13,15 @@
   which,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation {
   pname = "noto-fonts-color-emoji";
-  version = "2.051";
+  version = "2.051-unstable-2026-09-24";
 
   src = fetchFromGitHub {
     owner = "googlefonts";
     repo = "noto-emoji";
-    rev = "v${version}";
-    hash = "sha256-qngf8t5fLYAOtO2GMhbMv7I34RO/eYfNawW+Th/uaYQ=";
+    tag = "2026-09-24-unicode18_0";
+    hash = "sha256-Yxb2qLHTQl6ksk9DOvvvudAWlZ5pMfxOUeHGQoMnHHg=";
   };
 
   strictDeps = true;
