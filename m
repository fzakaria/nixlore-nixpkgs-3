From: "volth" <volth@volth.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] [cpan2nix] perlPackages.Mojolicious: 7.88 -> 7.93
Date: Wed, 29 Aug 2018 18:55:45 +0000
Message-ID: <45761.patch.471b3f1dec0a@nixpkgs.nixlore.dev>
In-Reply-To: <45761@nixpkgs.nixlore.dev>
References: <45761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45761/commits/471b3f1dec0a077748083d181660c0c6ddd21086
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index e36e7530299e..8b3c7c27aeed 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -10017,10 +10017,10 @@ let
     };
   };
   Mojolicious = buildPerlPackage rec {
-    name = "Mojolicious-7.88";
+    name = "Mojolicious-7.93";
     src = fetchurl {
       url = "mirror://cpan/authors/id/S/SR/SRI/${name}.tar.gz";
-      sha256 = "4c4c9c05131fcd175cd6370e15d2586baec1a3ec882cb6971e1f5f52b5e0d785";
+      sha256 = "00c30fc566fee0823af0a75bdf4f170531655df14beca6d51f0e453a43aaad5d";
     };
     meta = {
       homepage = https://mojolicious.org/;
