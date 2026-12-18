From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shopify-cli: 5.2.2 -> 5.2.10
Date: Fri, 18 Dec 2026 11:30:16 +0000
Message-ID: <604173.patch.e00ea4ec2825@nixpkgs.nixlore.dev>
In-Reply-To: <604173@nixpkgs.nixlore.dev>
References: <604173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604173/commits/e00ea4ec282527c7d45a440be80714a7e3afe0d7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shopify-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shopify-cli/package.nix b/pkgs/by-name/sh/shopify-cli/package.nix
index 63601537fc82..ebd1590bfeae 100644
--- a/pkgs/by-name/sh/shopify-cli/package.nix
+++ b/pkgs/by-name/sh/shopify-cli/package.nix
@@ -19,13 +19,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "shopify";
-  version = "5.2.2";
+  version = "5.2.10";
 
   src = fetchFromGitHub {
     owner = "shopify";
     repo = "cli";
     tag = finalAttrs.version;
-    hash = "sha256-jsP4afl/gd55sPznks2N6lBC896vptbE1QMPf08MONQ=";
+    hash = "sha256-o2o4/sJ7vHYf4EoCz7xhBuhCy+oq+THCpn6xuqA+cgU=";
   };
 
   pnpmDeps = fetchPnpmDeps {
