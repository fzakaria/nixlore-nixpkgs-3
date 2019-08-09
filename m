From: "volth" <volth@volth.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] [cpan2nix] perlPackages.ModernPerl: 1.20181021 -> 1.20190601
Date: Fri, 09 Aug 2019 12:02:37 +0000
Message-ID: <66381.patch.fc60843e1e49@nixpkgs.nixlore.dev>
In-Reply-To: <66381@nixpkgs.nixlore.dev>
References: <66381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66381/commits/fc60843e1e4954aa92bfd175e6aadd4cab6c74fd
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index b6c190a5802f..639326d07db8 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -10707,11 +10707,11 @@ let
 
   ModernPerl = buildPerlPackage {
     pname = "Modern-Perl";
-    version = "1.20181021";
+    version = "1.20190601";
 
     src = fetchurl {
-      url = mirror://cpan/authors/id/C/CH/CHROMATIC/Modern-Perl-1.20181021.tar.gz;
-      sha256 = "1d482b528f7c6c60f868d7d0bf0fcc9c3668250dc44fcb39a95b7c63e092c9c5";
+      url = mirror://cpan/authors/id/C/CH/CHROMATIC/Modern-Perl-1.20190601.tar.gz;
+      sha256 = "923c5d73c97314b15a6f658075ed50f5319de3bcceaf35f41f65e660042384e3";
     };
     meta = {
       homepage = https://github.com/chromatic/Modern-Perl;
