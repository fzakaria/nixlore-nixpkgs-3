From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.ena: 2.18.0 -> 2.19.0
Date: Mon, 21 Dec 2026 12:59:42 +0000
Message-ID: <605517.patch.431070748fee@nixpkgs.nixlore.dev>
In-Reply-To: <605517@nixpkgs.nixlore.dev>
References: <605517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605517/commits/431070748feebc2cba2cc72f314b25e3e6245e39
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/ena/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/ena/default.nix b/pkgs/os-specific/linux/ena/default.nix
index a8e76bf734de..bdd6566146e9 100644
--- a/pkgs/os-specific/linux/ena/default.nix
+++ b/pkgs/os-specific/linux/ena/default.nix
@@ -10,7 +10,7 @@ let
   rev-prefix = "ena_linux_";
 in
 stdenv.mkDerivation (finalAttrs: {
-  version = "2.18.0";
+  version = "2.19.0";
   pname = "ena";
   name = "${finalAttrs.pname}-${finalAttrs.version}-${kernel.version}";
 
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "amzn";
     repo = "amzn-drivers";
     rev = "${rev-prefix}${finalAttrs.version}";
-    hash = "sha256-nSGPO4ZKoneMgtbL9yNB6iL8ozLQSK7u8taEE97KLz8=";
+    hash = "sha256-UN5qYFr/cQCRx70WWGh6dEspENiZpC5tTVjzXtAnH8U=";
   };
 
   hardeningDisable = [ "pic" ];
