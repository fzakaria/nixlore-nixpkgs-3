From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stevenblack-blocklist: 3.16.135 -> 3.16.137
Date: Mon, 14 Dec 2026 11:54:11 +0000
Message-ID: <602294.patch.4728a4629d57@nixpkgs.nixlore.dev>
In-Reply-To: <602294@nixpkgs.nixlore.dev>
References: <602294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602294/commits/4728a4629d57156abcb3c93f46263364eafd1a63
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stevenblack-blocklist/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stevenblack-blocklist/package.nix b/pkgs/by-name/st/stevenblack-blocklist/package.nix
index 5f45b2123361..5275f7e04d1f 100644
--- a/pkgs/by-name/st/stevenblack-blocklist/package.nix
+++ b/pkgs/by-name/st/stevenblack-blocklist/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "stevenblack-blocklist";
-  version = "3.16.135";
+  version = "3.16.137";
 
   src = fetchFromGitHub {
     owner = "StevenBlack";
     repo = "hosts";
     tag = finalAttrs.version;
-    hash = "sha256-l/0dd1xg2hvfuDTlDADTnvsrXa3W9T9NZFAUM53H2r4=";
+    hash = "sha256-AskZpshhBtBwjvoHO3nj2y+ErX2qiM/ASfJP/u8ycTQ=";
   };
 
   outputs = [
