From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] schemacrawler: 18.0.3 -> 18.2.0
Date: Sun, 29 Nov 2026 05:26:06 +0000
Message-ID: <594892.patch.1e1aa9975392@nixpkgs.nixlore.dev>
In-Reply-To: <594892@nixpkgs.nixlore.dev>
References: <594892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594892/commits/1e1aa9975392b1d33b5b4b792aee5697c7bf8cbf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/schemacrawler/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/schemacrawler/package.nix b/pkgs/by-name/sc/schemacrawler/package.nix
index 557cbc958db6..93206d1f99b7 100644
--- a/pkgs/by-name/sc/schemacrawler/package.nix
+++ b/pkgs/by-name/sc/schemacrawler/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "schemacrawler";
-  version = "18.0.3";
+  version = "18.2.0";
 
   src = fetchzip {
     url = "https://github.com/schemacrawler/SchemaCrawler/releases/download/v${finalAttrs.version}/schemacrawler-${finalAttrs.version}-bin.zip";
-    hash = "sha256-x0xFRaarOUQ1uSREnWwql0LMdXBVGAHZsT/QXf1Rfak=";
+    hash = "sha256-Tp57rtgA7vTmhCQ45QDoRqSPv4pDGHc27dTziJdXcm8=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
