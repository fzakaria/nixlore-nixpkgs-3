From: "Michael Paepcke" <git@paepcke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/by-name/ru/rustpbx/package.nix
Date: Tue, 08 Dec 2026 08:42:18 +0000
Message-ID: <599123.patch.80e3549f8e17@nixpkgs.nixlore.dev>
In-Reply-To: <599123@nixpkgs.nixlore.dev>
References: <599123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599123/commits/80e3549f8e170defe956abae79f40860d0ca541a
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208084218.lPtJi_47kGLiJ-8bAa_pQsL2N5KQA_2p1pBSc--ORLs@z>

Co-authored-by: Leonard Sheng Sheng Lee <leonard.sheng.sheng.lee@gmail.com>
---
 pkgs/by-name/ru/rustpbx/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ru/rustpbx/package.nix b/pkgs/by-name/ru/rustpbx/package.nix
index 11bcbdff006b..a274657ee6f5 100644
--- a/pkgs/by-name/ru/rustpbx/package.nix
+++ b/pkgs/by-name/ru/rustpbx/package.nix
@@ -18,8 +18,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   src = fetchFromGitHub {
     owner = "restsend";
     repo = "rustpbx";
-    rev = "d29013bf1b4020bdf320bd90aa00157b80ebbcbe";
-    hash = "sha256-QBXSgjAddv2SfOdxBD/PEpCbnMUEg+bUT6YTgZiOwHA=";
+    rev = "68dc67b36f182653266c407511c811b732c8f1aa";
+    hash = "sha256-hKlCb/7kmvif9zyufdhftLlnEt012Tfk+hN/T8Nke5s=";
+    tag = "${finalAttrs.version}"; # The common `v` prefix is not used in the upstream project.
   };
 
   # Upstream does not commit Cargo.lock.
