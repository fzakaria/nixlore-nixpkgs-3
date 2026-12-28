From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/63] perlPackages.FilePath: 2.18 -> 2.24
Date: Mon, 28 Dec 2026 03:12:31 +0000
Message-ID: <608321.patch.98f80daed846@nixpkgs.nixlore.dev>
In-Reply-To: <608321@nixpkgs.nixlore.dev>
References: <608321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608321/commits/98f80daed8464a8b3d4720c8a3e0d3d80a773d4f
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 183d80c2d6dd..54b69e16d38c 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -14226,10 +14226,10 @@ with self;
 
   FilePath = buildPerlPackage {
     pname = "File-Path";
-    version = "2.18";
+    version = "2.24";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/J/JK/JKEENAN/File-Path-2.18.tar.gz";
-      hash = "sha256-mA8KF+2zU99G6c17NX+fWSnN4PgMRf16Bs9+DovWrd0=";
+      url = "mirror://cpan/authors/id/J/JK/JKEENAN/File-Path-2.24.tar.gz";
+      hash = "sha256-YEydEkND3reLzTEa8JedyN2okeBK6wHPzQaQPV72rrc=";
     };
     meta = {
       description = "Create or remove directory trees";
