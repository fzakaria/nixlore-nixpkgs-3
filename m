From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/63] perlPackages.JSON: 4.10 -> 4.12
Date: Mon, 28 Dec 2026 03:12:57 +0000
Message-ID: <608321.patch.7998f51e7ff0@nixpkgs.nixlore.dev>
In-Reply-To: <608321@nixpkgs.nixlore.dev>
References: <608321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608321/commits/7998f51e7ff0228b789a5f3919b6e7368ad1b9df
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 659d926d9c74..25a262e35c82 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -18625,10 +18625,10 @@ with self;
 
   JSON = buildPerlPackage {
     pname = "JSON";
-    version = "4.10";
+    version = "4.12";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/I/IS/ISHIGAKI/JSON-4.10.tar.gz";
-      hash = "sha256-34tRQ9mn3pnEe1XxoXC9H2n3EZNcGGptwKtW3QV1jjU=";
+      url = "mirror://cpan/authors/id/I/IS/ISHIGAKI/JSON-4.12.tar.gz";
+      hash = "sha256-mpHBzgkgwUHJMr6g7R3H6SMOOkQ7DaHDFbgIbxswksw=";
     };
     # Force core provided JSON::PP backend when cross building since dynamic
     # loading attempts of other backends presumably fail
