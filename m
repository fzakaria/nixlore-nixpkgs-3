From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.glob: 0.7.10 -> 0.7.11
Date: Thu, 11 Aug 2016 20:49:36 +0000
Message-ID: <17674.patch.3e13cfc18f1c@nixpkgs.nixlore.dev>
In-Reply-To: <17674@nixpkgs.nixlore.dev>
References: <17674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17674/commits/3e13cfc18f1c8ebd2c7d68bfc655862b3655a262
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this version is a bugfix release for darwin
---
 pkgs/development/haskell-modules/hackage-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index a3c87a5ef9a0..7b26063bd775 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -6303,8 +6303,8 @@ self: {
      }:
      mkDerivation {
        pname = "Glob";
-       version = "0.7.10";
-       sha256 = "db8f67725566df72379cdbbdb2f7aaf6500163b94924229b4b0aa9bbaa9804a7";
+       version = "0.7.11";
+       sha256 = "0xy332m8wbr3cgvayqvhq7rli3yd3k71cdzqzsg159z6w05zj8qa";
        libraryHaskellDepends = [
          base containers directory dlist filepath transformers
          transformers-compat
