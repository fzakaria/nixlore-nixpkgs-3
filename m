From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/63] perlPackages.Error: 0.17030 -> 0.17032
Date: Mon, 28 Dec 2026 03:12:30 +0000
Message-ID: <608321.patch.312b5501473a@nixpkgs.nixlore.dev>
In-Reply-To: <608321@nixpkgs.nixlore.dev>
References: <608321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608321/commits/312b5501473a8fb183961396fdd2bf1d3df1ad85
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 02a45fb3c070..183d80c2d6dd 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -12634,10 +12634,10 @@ with self;
 
   Error = buildPerlModule {
     pname = "Error";
-    version = "0.17030";
+    version = "0.17032";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SH/SHLOMIF/Error-0.17030.tar.gz";
-      hash = "sha256-NNOCJ2wPsNazg1W5TJajCxLYNNVmLrU/CI7iXj5xKSQ=";
+      url = "mirror://cpan/authors/id/S/SH/SHLOMIF/Error-0.17032.tar.gz";
+      hash = "sha256-ZmdNzOpdHrWDZhEszvK8wkN7AhBhWWghXG9N5kxrWHE=";
     };
     meta = {
       description = "Error/exception handling in an OO-ish way";
