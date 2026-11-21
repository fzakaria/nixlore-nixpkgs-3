From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ddns-go: 6.17.8 -> 6.18.3
Date: Sat, 21 Nov 2026 15:17:32 +0000
Message-ID: <591357.patch.dfb38e27cd22@nixpkgs.nixlore.dev>
In-Reply-To: <591357@nixpkgs.nixlore.dev>
References: <591357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591357/commits/dfb38e27cd22310b05310b409544e46f6f5d5a44
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dd/ddns-go/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dd/ddns-go/package.nix b/pkgs/by-name/dd/ddns-go/package.nix
index 67fc2154a361..6348c15b80ea 100644
--- a/pkgs/by-name/dd/ddns-go/package.nix
+++ b/pkgs/by-name/dd/ddns-go/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "ddns-go";
-  version = "6.17.8";
+  version = "6.18.3";
 
   src = fetchFromGitHub {
     owner = "jeessy2";
     repo = "ddns-go";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-28//o+z7qnbmyxoCSV68LjyTHJP3wt2shTOC3vjfKW8=";
+    hash = "sha256-G71mf+m/SZOTUZoxTBWBvfqGnzMAR4F4t6dakwT/wCM=";
   };
 
-  vendorHash = "sha256-BFPWDBGBvWWm7wHwrRNxl4agYcvlzVGD+BNsYJ5fi84=";
+  vendorHash = "sha256-DxQ9CIss28V4XbwPzEnPbL8PQAGGoLsElFtWQqqviqk=";
 
   ldflags = [
     "-X main.version=${finalAttrs.version}"
