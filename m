From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/63] perlPackages.TextBalanced: 2.06 -> 2.08
Date: Mon, 28 Dec 2026 03:13:02 +0000
Message-ID: <608321.patch.219ab4955197@nixpkgs.nixlore.dev>
In-Reply-To: <608321@nixpkgs.nixlore.dev>
References: <608321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608321/commits/219ab4955197aa66c93694dfe9bf266bb31607f5
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index b7bb3eaee23e..af5bf80e9248 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -36285,10 +36285,10 @@ with self;
 
   TextBalanced = buildPerlPackage {
     pname = "Text-Balanced";
-    version = "2.06";
+    version = "2.08";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SH/SHAY/Text-Balanced-2.06.tar.gz";
-      hash = "sha256-dz4PDyHAyyz2ZM7muij/cCWbq8yJL5tlD5y9oAvgkq0=";
+      url = "mirror://cpan/authors/id/S/SH/SHAY/Text-Balanced-2.08.tar.gz";
+      hash = "sha256-rbTolsADzSx8mhsIptlmD0TRKkBYwnRoFfIVMl2j7Lg=";
     };
     meta = {
       description = "Extract delimited text sequences from strings";
