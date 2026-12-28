From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/63] perlPackages.DataDump: 1.25 -> 1.28
Date: Mon, 28 Dec 2026 03:12:52 +0000
Message-ID: <608321.patch.3aafd530f752@nixpkgs.nixlore.dev>
In-Reply-To: <608321@nixpkgs.nixlore.dev>
References: <608321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608321/commits/3aafd530f75220bef1c3c265877427143dfe8804
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 3f17cfab115a..3578886dfe6e 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -8386,10 +8386,10 @@ with self;
 
   DataDump = buildPerlPackage {
     pname = "Data-Dump";
-    version = "1.25";
+    version = "1.28";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/G/GA/GARU/Data-Dump-1.25.tar.gz";
-      hash = "sha256-pKpuDdvznVrUm93+D4nZ2oZOO8APYnEl0bxYBHL1P70=";
+      url = "mirror://cpan/authors/id/G/GA/GARU/Data-Dump-1.28.tar.gz";
+      hash = "sha256-LOczc4krm3AXBnhTDawZLsPf6RSLsG/se+y6U2/AQN8=";
     };
     meta = {
       description = "Pretty printing of data structures";
