From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/63] perlPackages.JSONPP: 4.16 -> 4.19
Date: Mon, 28 Dec 2026 03:12:56 +0000
Message-ID: <608321.patch.61d66b047b5f@nixpkgs.nixlore.dev>
In-Reply-To: <608321@nixpkgs.nixlore.dev>
References: <608321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608321/commits/61d66b047b5f860ebec4bfc621d25c6a23d17974
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 7661eab95a07..659d926d9c74 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -18709,10 +18709,10 @@ with self;
 
   JSONPP = buildPerlPackage {
     pname = "JSON-PP";
-    version = "4.16";
+    version = "4.19";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/I/IS/ISHIGAKI/JSON-PP-4.16.tar.gz";
-      hash = "sha256-i8LxYrr8QmRcSJkFrXJUDw08KEs2DJYpkJUYPDDMl4k=";
+      url = "mirror://cpan/authors/id/I/IS/ISHIGAKI/JSON-PP-4.19.tar.gz";
+      hash = "sha256-1TQAaMP2Q5N5j7t3y3khRbjdvv2m/Tibtcx2Qr8hPv8=";
     };
     meta = {
       description = "JSON::XS compatible pure-Perl module";
