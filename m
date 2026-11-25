From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raiderio-client: 6.0.4 -> 6.1.1
Date: Wed, 25 Nov 2026 17:58:51 +0000
Message-ID: <593196.patch.5fac2a66c4c3@nixpkgs.nixlore.dev>
In-Reply-To: <593196@nixpkgs.nixlore.dev>
References: <593196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593196/commits/5fac2a66c4c3aef7823609420902808057ff1fb9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/raiderio-client/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/raiderio-client/package.nix b/pkgs/by-name/ra/raiderio-client/package.nix
index 82d8f2271bb4..3974d51a599f 100644
--- a/pkgs/by-name/ra/raiderio-client/package.nix
+++ b/pkgs/by-name/ra/raiderio-client/package.nix
@@ -8,12 +8,12 @@
 
 let
   pname = "raiderio-client";
-  version = "6.0.4";
+  version = "6.1.1";
 
   sources = {
     x86_64-linux = {
       arch = "x86_64";
-      hash = "sha256-gWTkiuexMe79AwJ2aQSMzo5C89ONmhsstKEOVm2Z0o8=";
+      hash = "sha256-cb0yhEQ1N296Yju+eke37mmlCRoVjjVzO18Av+rFgmM=";
     };
     aarch64-linux = {
       arch = "arm64";
