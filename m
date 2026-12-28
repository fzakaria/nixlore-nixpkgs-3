From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/63] perlPackages.MailDKIM: 1.20230911 -> 1.20261116
Date: Mon, 28 Dec 2026 03:13:01 +0000
Message-ID: <608321.patch.23a5426ed60a@nixpkgs.nixlore.dev>
In-Reply-To: <608321@nixpkgs.nixlore.dev>
References: <608321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608321/commits/23a5426ed60a86aef6fa60d95d60805b7b3dbcdb
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index b0bdc42aa202..e140f0b989ab 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -20820,10 +20820,10 @@ with self;
 
   MailDKIM = buildPerlPackage {
     pname = "Mail-DKIM";
-    version = "1.20230911";
+    version = "1.20261116";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MB/MBRADSHAW/Mail-DKIM-1.20230911.tar.gz";
-      hash = "sha256-kecxcoK3JM+9LJtuZjDvFDKISLb8UgPv1w3sL7hyaMo=";
+      url = "mirror://cpan/authors/id/M/MB/MBRADSHAW/Mail-DKIM-1.20261116.tar.gz";
+      hash = "sha256-7o+WxMck5MWhv+I726HZK5c398jyUR046DY59QVoS90=";
     };
     propagatedBuildInputs = [
       CryptOpenSSLRSA
