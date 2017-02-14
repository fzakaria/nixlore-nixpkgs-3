From: "Jean-Pierre PRUNARET" <jean-pierre+git@prunetwork.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Perl::CGI: 4.31 -> 4.35
Date: Tue, 14 Feb 2017 10:47:54 +0000
Message-ID: <22785.patch.c9d822b51803@nixpkgs.nixlore.dev>
In-Reply-To: <22785@nixpkgs.nixlore.dev>
References: <22785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22785/commits/c9d822b51803504056cbc49365c950b0f1e8f832
X-GitHub-Login: jpierre03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index f50d5dfe38d8..95d7810aeec9 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -1555,10 +1555,10 @@ let self = _self // overrides; _self = with self; {
   };
 
   CGI = buildPerlPackage rec {
-    name = "CGI-4.31";
+    name = "CGI-4.35";
     src = fetchurl {
       url = "mirror://cpan/authors/id/L/LE/LEEJO/${name}.tar.gz";
-      sha256 = "dee34f45525efb698d02c56ba2458a72acc34c4dcb05344706b587840b4e8c99";
+      sha256 = "07gwnlc7vq58fjwmfsrv0hfyirqqdrpjhf89caq34rjrkz2wsd0b";
     };
     buildInputs = [ TestDeep TestWarn ];
     propagatedBuildInputs = [ HTMLParser self."if" ];
