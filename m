From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/63] perlPackages.IOCompress: 2.221 -> 2.225
Date: Mon, 28 Dec 2026 03:13:11 +0000
Message-ID: <608321.patch.8c98fde830c1@nixpkgs.nixlore.dev>
In-Reply-To: <608321@nixpkgs.nixlore.dev>
References: <608321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608321/commits/8c98fde830c1ad1de8d18bc2f5052af4c817aef1
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 09a48e8462ec..0a7586de1d6e 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -17879,10 +17879,10 @@ with self;
 
   IOCompress = buildPerlPackage {
     pname = "IO-Compress";
-    version = "2.221";
+    version = "2.225";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PM/PMQS/IO-Compress-2.221.tar.gz";
-      hash = "sha256-r0LJyRBK3313LSVcDZpASjRi6kXnvELQbaCgtR3j0K4=";
+      url = "mirror://cpan/authors/id/P/PM/PMQS/IO-Compress-2.225.tar.gz";
+      hash = "sha256-UkQnm8WqKWN+THf0W15U2byMKeLwfSIYB4PMewbli18=";
     };
     propagatedBuildInputs = [
       CompressRawBzip2
