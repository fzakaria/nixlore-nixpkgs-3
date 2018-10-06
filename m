From: "volth" <volth@volth.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/70] [cpan2nix] perlPackages.TextBibTeX: cleanup
Date: Sat, 06 Oct 2018 10:51:58 +0000
Message-ID: <47964.patch.a172229664b7@nixpkgs.nixlore.dev>
In-Reply-To: <47964@nixpkgs.nixlore.dev>
References: <47964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47964/commits/a172229664b7438011648f3c355b00c1137725d9
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 61b43c021457..2229ca10ae98 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -16012,7 +16012,6 @@ let
       description = "Interface to read and parse BibTeX files";
       license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
     };
-    propagatedBuildInputs = [ ScalarListUtils ];
   };
 
   TextBrew = buildPerlPackage rec {
