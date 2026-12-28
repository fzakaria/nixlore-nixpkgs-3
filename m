From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 63/63] perlPackages.Clone: 0.46 -> 0.53
Date: Mon, 28 Dec 2026 03:13:31 +0000
Message-ID: <608321.patch.549487a39231@nixpkgs.nixlore.dev>
In-Reply-To: <608321@nixpkgs.nixlore.dev>
References: <608321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608321/commits/549487a3923156de96be7869b32c545b48b7c58c
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index d77c5e6a4469..02a45fb3c070 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -5701,10 +5701,10 @@ with self;
 
   Clone = buildPerlPackage {
     pname = "Clone";
-    version = "0.46";
+    version = "0.53";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/G/GA/GARU/Clone-0.46.tar.gz";
-      hash = "sha256-qt7tXkyL1rvfaMDdAGbLUT4Wq55bQ4LcSgqv1ViQaXs=";
+      url = "mirror://cpan/authors/id/A/AT/ATOOMIC/Clone-0.53.tar.gz";
+      hash = "sha256-LKkA1oBvpd8V06kM/kw1UTeMxnifsnLVGo5dUnyJ6iY=";
     };
     buildInputs = [ BCOW ];
     meta = {
