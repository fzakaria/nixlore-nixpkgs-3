From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 56/63] perlPackages.Mojolicious: 9.53 -> 9.57
Date: Mon, 28 Dec 2026 03:13:24 +0000
Message-ID: <608321.patch.2f5a4925ff37@nixpkgs.nixlore.dev>
In-Reply-To: <608321@nixpkgs.nixlore.dev>
References: <608321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608321/commits/2f5a4925ff37d4a401ccd683c694026437081973
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228031324.1WSoIYCKjIXPtTX848iubvvyCrQtXGpTJnGis_mvnjE@z>

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index d327d1b7e269..c0fcb9dc559a 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -23007,10 +23007,10 @@ with self;
 
   Mojolicious = buildPerlPackage {
     pname = "Mojolicious";
-    version = "9.53";
+    version = "9.57";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SR/SRI/Mojolicious-9.53.tar.gz";
-      hash = "sha256-ehQX1hg5KeJ0iFyB4QnjozHAWcM84YJJKcHegdn+c78=";
+      url = "mirror://cpan/authors/id/S/SR/SRI/Mojolicious-9.57.tar.gz";
+      hash = "sha256-9LOxwMCDzBGqNuQDDGeFi0yulb/3YEXY9NfFID7yJkI=";
     };
     meta = {
       description = "Real-time web framework";
