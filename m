From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pihole-ftl: 6.9 -> 6.9.1
Date: Mon, 21 Dec 2026 00:33:26 +0000
Message-ID: <605276.patch.8590bd86c391@nixpkgs.nixlore.dev>
In-Reply-To: <605276@nixpkgs.nixlore.dev>
References: <605276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605276/commits/8590bd86c391cfea9e732c677a67b1896da1f2ba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pihole-ftl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pihole-ftl/package.nix b/pkgs/by-name/pi/pihole-ftl/package.nix
index d3b0fc79db1c..264c1ed02803 100644
--- a/pkgs/by-name/pi/pihole-ftl/package.nix
+++ b/pkgs/by-name/pi/pihole-ftl/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pihole-ftl";
-  version = "6.9";
+  version = "6.9.1";
 
   src = fetchFromGitHub {
     owner = "pi-hole";
     repo = "FTL";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-m4nNczkxdsWtOPxDlRtXWVTChBZaDkvO6vjkCKxCGqM=";
+    hash = "sha256-7HfcOKGCzHBjU3/06kwLBA0ssaZ7HGWn9aJCos26U1o=";
   };
 
   nativeBuildInputs = [
