From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/63] perlPackages.CryptX: 0.089 -> 0.093
Date: Mon, 28 Dec 2026 03:13:06 +0000
Message-ID: <608321.patch.26d364f6aa94@nixpkgs.nixlore.dev>
In-Reply-To: <608321@nixpkgs.nixlore.dev>
References: <608321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608321/commits/26d364f6aa9476c50e7a5550470011dd2684539c
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index adbee8bf2bbd..ec2a42218e7f 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -8269,10 +8269,10 @@ with self;
 
   CryptX = buildPerlPackage {
     pname = "CryptX";
-    version = "0.089";
+    version = "0.093";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MI/MIK/CryptX-0.089.tar.gz";
-      hash = "sha256-8Od8few5ZxqFnzjfJdK/8wARvPVfLZ0PIMJrekR8n7Q=";
+      url = "mirror://cpan/authors/id/M/MI/MIK/CryptX-0.093.tar.gz";
+      hash = "sha256-SS5IjoU2aFyiVByAxO3gPrAjiFRt8chbeJWuoT78vlY=";
     };
     meta = {
       description = "Cryptographic toolkit";
