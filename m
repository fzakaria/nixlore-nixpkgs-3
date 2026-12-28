From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/63] perlPackages.ConfigGeneral: 2.65 -> 2.69
Date: Mon, 28 Dec 2026 03:12:53 +0000
Message-ID: <608321.patch.8371bb10b86d@nixpkgs.nixlore.dev>
In-Reply-To: <608321@nixpkgs.nixlore.dev>
References: <608321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608321/commits/8371bb10b86d72552ed56cd848cf4c12c4a3be9e
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 3578886dfe6e..69fefd276413 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -6076,10 +6076,10 @@ with self;
 
   ConfigGeneral = buildPerlPackage {
     pname = "Config-General";
-    version = "2.65";
+    version = "2.69";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/T/TL/TLINDEN/Config-General-2.65.tar.gz";
-      hash = "sha256-TW1XVL46nzCQaDbwzBDlVMiDLhTnoTQe+xWwXXBvxY8=";
+      url = "mirror://cpan/authors/id/T/TL/TLINDEN/Config-General-2.69.tar.gz";
+      hash = "sha256-ZTikfmlQvKCwtqxMaael6RX8Us8GA0bZNfFlcP7IbUM=";
     };
     meta = {
       description = "Generic Config Module";
