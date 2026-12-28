From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/63] perlPackages.ArchiveZip: 1.68 -> 1.70
Date: Mon, 28 Dec 2026 03:13:04 +0000
Message-ID: <608321.patch.4b3a386e77dd@nixpkgs.nixlore.dev>
In-Reply-To: <608321@nixpkgs.nixlore.dev>
References: <608321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608321/commits/4b3a386e77dd9fc01883db82a9e4d20db0035266
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 0966f3e25df4..7661eab95a07 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -1850,10 +1850,10 @@ with self;
 
   ArchiveZip = buildPerlPackage {
     pname = "Archive-Zip";
-    version = "1.68";
+    version = "1.70";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PH/PHRED/Archive-Zip-1.68.tar.gz";
-      hash = "sha256-mE4YXXhbr2EpxudfjrREEXRawAv2Ei+xyOgio4YexlA=";
+      url = "mirror://cpan/authors/id/P/PH/PHRED/Archive-Zip-1.70.tar.gz";
+      hash = "sha256-ishmmD0FIF+D/0SQDWqsnKYnsj0Co8rtUZ95EeT5yFg=";
     };
     buildInputs = [ TestMockModule ];
     meta = {
