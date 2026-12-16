From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proton-cachyos-bin: 11.0-20261015 -> 11.0-20261204
Date: Wed, 16 Dec 2026 22:31:27 +0000
Message-ID: <603433.patch.a2a8c53c8d4c@nixpkgs.nixlore.dev>
In-Reply-To: <603433@nixpkgs.nixlore.dev>
References: <603433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603433/commits/a2a8c53c8d4c78029da072b2c4c9b71483d4e4c2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216223127.F6mQwAs-c2alg49zqlKPYRlo4TjqIQ-et6ae1RZtbRg@z>

---
 pkgs/by-name/pr/proton-cachyos-bin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/proton-cachyos-bin/package.nix b/pkgs/by-name/pr/proton-cachyos-bin/package.nix
index 76b760cf92a5..54454071bb06 100644
--- a/pkgs/by-name/pr/proton-cachyos-bin/package.nix
+++ b/pkgs/by-name/pr/proton-cachyos-bin/package.nix
@@ -8,21 +8,21 @@ mkProtonBinDerivation (finalAttrs: {
   steamDisplayName = "Proton-CachyOS";
 
   pname = "proton-cachyos-bin";
-  version = "11.0-20261015";
+  version = "11.0-20261204";
 
   variants = {
     "x86_64-linux" = {
       toolName = "proton-cachyos-${finalAttrs.version}-slr-x86_64";
       src = fetchzip {
         url = "https://github.com/CachyOS/proton-cachyos/releases/download/cachyos-${finalAttrs.version}-slr/proton-cachyos-${finalAttrs.version}-slr-x86_64.tar.xz";
-        hash = "sha256-Vb1AvDQLIpgxr3ABPMstM3DFRN1tfUD+6OnhQirMnAQ=";
+        hash = "sha256-U2p6IaV8oX824j2lVS1gv3V2vTn0OmrxgxSj5HFbWBU=";
       };
     };
     "aarch64-linux" = {
       toolName = "proton-cachyos-${finalAttrs.version}-slr-arm64";
       src = fetchzip {
         url = "https://github.com/CachyOS/proton-cachyos/releases/download/cachyos-${finalAttrs.version}-slr/proton-cachyos-${finalAttrs.version}-slr-arm64.tar.xz";
-        hash = "sha256-xV683d43wjkDyERXknf4yDzQbWVlD3w+Wo4H6AxeIis=";
+        hash = "sha256-QpIDYpiW4C6814MfkJ7J8S+vJ13Lcm+r5FeFj50uHZE=";
       };
     };
   };
