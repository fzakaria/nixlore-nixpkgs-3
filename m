From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mobile-broadband-provider-info: 20240407 -> 20261111
Date: Fri, 18 Dec 2026 20:41:44 +0000
Message-ID: <604394.patch.4450d430d369@nixpkgs.nixlore.dev>
In-Reply-To: <604394@nixpkgs.nixlore.dev>
References: <604394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604394/commits/4450d430d3693cb893b6df6a69a2c09db96d5084
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3396c302823b3f15c91ec092649979bc57bbea6e)
---
 pkgs/by-name/mo/mobile-broadband-provider-info/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/mobile-broadband-provider-info/package.nix b/pkgs/by-name/mo/mobile-broadband-provider-info/package.nix
index 20058aa6a22d..4cfb6e126db8 100644
--- a/pkgs/by-name/mo/mobile-broadband-provider-info/package.nix
+++ b/pkgs/by-name/mo/mobile-broadband-provider-info/package.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation rec {
   pname = "mobile-broadband-provider-info";
-  version = "20240407";
+  version = "20261111";
 
   src = fetchurl {
     url = "mirror://gnome/sources/${pname}/${version}/${pname}-${version}.tar.xz";
-    hash = "sha256-ib/v8hX0v/jpw/8uwlJQ/bCA0R6b+lnG/HGYKsAcgUo=";
+    hash = "sha256-5ZHB0yfClpZLGumeb5RYlSsfjiczemvEs/Po5VAWoYI=";
   };
 
   nativeBuildInputs = [
