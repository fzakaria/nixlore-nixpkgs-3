From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/63] perlPackages.TimeDate: 2.33 -> 2.40
Date: Mon, 28 Dec 2026 03:12:32 +0000
Message-ID: <608321.patch.87e2c7a79bae@nixpkgs.nixlore.dev>
In-Reply-To: <608321@nixpkgs.nixlore.dev>
References: <608321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608321/commits/87e2c7a79baeccd7f2bcc2ccbcccd64beb675b6e
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 54b69e16d38c..b7bb3eaee23e 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -37511,10 +37511,10 @@ with self;
 
   TimeDate = buildPerlPackage {
     pname = "TimeDate";
-    version = "2.33";
+    version = "2.40";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/A/AT/ATOOMIC/TimeDate-2.33.tar.gz";
-      hash = "sha256-wLacSwOd5vUBsNnxPsWMhrBAwffpsn7ySWUcFD1gXrI=";
+      url = "mirror://cpan/authors/id/A/AT/ATOOMIC/TimeDate-2.40.tar.gz";
+      hash = "sha256-yJbqXyAYNjNMtCbrHcwVwyhYKfkhrdbHZ5W4uEBeqx8=";
     };
     meta = {
       description = "Miscellaneous timezone manipulations routines";
