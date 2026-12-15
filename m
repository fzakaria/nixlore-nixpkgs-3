From: "Charlotte Hartmann Paludo" <git@charlotteharludo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.duckling: add charludo as maintainer
Date: Tue, 15 Dec 2026 07:54:46 +0000
Message-ID: <602674.patch.3cd02bf9b471@nixpkgs.nixlore.dev>
In-Reply-To: <602674@nixpkgs.nixlore.dev>
References: <602674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602674/commits/3cd02bf9b4716476096e57b8cce7287415bac468
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix/main.yaml         | 2 ++
 pkgs/development/haskell-modules/hackage-packages.nix           | 1 +
 2 files changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 072e9eb8da1e..01c8890a6dbf 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -185,6 +185,8 @@ package-maintainers:
     - termonad
   centromere:
     - nfc
+  charludo:
+    - duckling
   danielrolls:
     - aws-spend-summary
     - byte-count-reader
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index aaaed103c4fc..c901b11b7657 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -212225,6 +212225,7 @@ self: {
       ];
       description = "A Haskell library for parsing text into structured data";
       license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
+      maintainers = [ lib.maintainers.charludo ];
     }
   ) { };
 
