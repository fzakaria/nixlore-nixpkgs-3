From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/23] hackage2nix: gcodehs and ttn-client can't be build because of broken dependencies
Date: Mon, 25 May 2020 00:27:05 +0000
Message-ID: <88841.patch.0c94b1f1e613@nixpkgs.nixlore.dev>
In-Reply-To: <88841@nixpkgs.nixlore.dev>
References: <88841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88841/commits/0c94b1f1e613931016ccbabc2448e67dd9a907c6
X-GitHub-Login: Aver1y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix.yaml          | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 3440355dc06c..caf20e596c9c 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -2677,11 +2677,11 @@ package-maintainers:
   sorki:
     - cayene-lpp
     - data-stm32
-    - gcodehs
+    # - gcodehs
     - nix-derivation
     - nix-narinfo
     - ttn
-    - ttn-client
+    # - ttn-client
     - zre
 
 unsupported-platforms:
@@ -5148,6 +5148,7 @@ broken-packages:
   - gas
   - gbu
   - gc-monitoring-wai
+  - gcodehs
   - gconf
   - gdax
   - gdiff-ig
@@ -10336,6 +10337,7 @@ broken-packages:
   - tsvsql
   - tsweb
   - ttask
+  - ttn-client
   - tttool
   - tubes
   - tuntap
