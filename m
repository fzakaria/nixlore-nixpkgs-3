From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/63] perlPackages.ArchiveTar: 3.12 -> 3.14
Date: Mon, 28 Dec 2026 03:13:12 +0000
Message-ID: <608321.patch.b310b04281d8@nixpkgs.nixlore.dev>
In-Reply-To: <608321@nixpkgs.nixlore.dev>
References: <608321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608321/commits/b310b04281d87e927f90824e48a1f23f2a162a16
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 0a7586de1d6e..0966f3e25df4 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -1815,10 +1815,10 @@ with self;
 
   ArchiveTar = buildPerlPackage {
     pname = "Archive-Tar";
-    version = "3.12";
+    version = "3.14";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/B/BI/BINGOS/Archive-Tar-3.12.tar.gz";
-      hash = "sha256-ARTvObZfSfiWgoOrR3Gdfoj5jXNg/jZJvjMcf1PVgyw=";
+      url = "mirror://cpan/authors/id/B/BI/BINGOS/Archive-Tar-3.14.tar.gz";
+      hash = "sha256-F3zgUGEkr74++Vg2dh+weZyUG4e3m6xIm93Gzahg2QQ=";
     };
     meta = {
       description = "Manipulates TAR archives";
