From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gthumb: 4.0.3 -> 4.0.4
Date: Thu, 24 Dec 2026 10:24:59 +0000
Message-ID: <606840.patch.123b82131778@nixpkgs.nixlore.dev>
In-Reply-To: <606840@nixpkgs.nixlore.dev>
References: <606840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606840/commits/123b82131778765c1b40028d959930e9fe820b04
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gthumb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gt/gthumb/package.nix b/pkgs/by-name/gt/gthumb/package.nix
index ca17c23657cc..2918cba92e4f 100644
--- a/pkgs/by-name/gt/gthumb/package.nix
+++ b/pkgs/by-name/gt/gthumb/package.nix
@@ -30,11 +30,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gthumb";
-  version = "4.0.3";
+  version = "4.0.4";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gthumb/${lib.versions.majorMinor finalAttrs.version}/gthumb-${finalAttrs.version}.tar.xz";
-    hash = "sha256-N9F8jqsAELAB16bNp3bYHHP7Fpq8KPmpMOCvxXrIl40=";
+    hash = "sha256-gV/jMpf+Q7FlBtVxUnDQV83hrHINFTIpohQM39Z3Tjk=";
   };
 
   strictDeps = true;
