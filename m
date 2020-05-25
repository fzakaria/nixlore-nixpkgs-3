From: "Richard Marko" <srk@48.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/23] haskellPackages: add me as maintainer for my packages
Date: Mon, 25 May 2020 00:27:01 +0000
Message-ID: <88841.patch.b9051b876e24@nixpkgs.nixlore.dev>
In-Reply-To: <88841@nixpkgs.nixlore.dev>
References: <88841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88841/commits/b9051b876e24c333ffc6f79c9c16f61a5cefa067
X-GitHub-Login: Aver1y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and nix-derivation which I care about.
---
 .../haskell-modules/configuration-hackage2nix.yaml       | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index cf320ad1d414..1cb5786658ef 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -2674,6 +2674,15 @@ package-maintainers:
     - hlint
     - releaser
     - taskwarrior
+  sorki:
+    - cayene-lpp
+    - data-stm32
+    - gcodehs
+    - nix-derivation
+    - nix-narinfo
+    - ttn
+    - ttn-client
+    - zre
 
 unsupported-platforms:
   alsa-mixer:                                   [ x86_64-darwin ]
