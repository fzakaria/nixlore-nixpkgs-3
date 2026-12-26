From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tshark: 4.6.10 -> 5.0.1
Date: Sat, 26 Dec 2026 13:43:04 +0000
Message-ID: <607641.patch.19cd0591e0bf@nixpkgs.nixlore.dev>
In-Reply-To: <607641@nixpkgs.nixlore.dev>
References: <607641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607641/commits/19cd0591e0bf34cf5a34226cd4969abaa2bdac45
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wireshark/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wi/wireshark/package.nix b/pkgs/by-name/wi/wireshark/package.nix
index c85ffa443282..2363f6338130 100644
--- a/pkgs/by-name/wi/wireshark/package.nix
+++ b/pkgs/by-name/wi/wireshark/package.nix
@@ -60,7 +60,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wireshark-${if withQt then "qt" else "cli"}";
-  version = "4.6.10";
+  version = "5.0.1";
 
   outputs = [
     "out"
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     repo = "wireshark";
     owner = "wireshark";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Vgv2U6YSXylF5lu6i5BHN5uY24ZQcGX0DZbv3G5UXoA=";
+    hash = "sha256-ELIShNSC5FbaLKSpevjl3d3vD3yUaAfrXOSTd5pXrGM=";
     # GitLab expands export-subst refs, which change over time
     # https://github.com/NixOS/nixpkgs/issues/84312
     postFetch = ''
