From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] iso-flags-png-320x240: fix version date
Date: Thu, 21 May 2026 14:27:57 +0000
Message-ID: <522675.patch.3fcb67a99d44@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/3fcb67a99d445747fc53d60156050f0e9a09947a
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/joielechong/iso-country-flags-svg-collection/commit/9ebbd577b9a70fbfd9a1931be80c66e0d2f31a9d was made at 2018-01-18
---
 pkgs/by-name/is/iso-flags/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/is/iso-flags/package.nix b/pkgs/by-name/is/iso-flags/package.nix
index 679cb5edf42e..b7d5bc86502b 100644
--- a/pkgs/by-name/is/iso-flags/package.nix
+++ b/pkgs/by-name/is/iso-flags/package.nix
@@ -10,7 +10,7 @@
 
 stdenvNoCC.mkDerivation {
   pname = "iso-flags";
-  version = "0-unstable-2020-01-18";
+  version = "0-unstable-2018-01-18";
 
   src = fetchFromGitHub {
     owner = "joielechong";
