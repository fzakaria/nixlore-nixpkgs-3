From: "Kevin Quick" <quick@sparq.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Use Brick 0.17 because 0.16 is not compatible with vty_5_15 specified by common configuration.
Date: Sat, 28 Jan 2017 23:05:06 +0000
Message-ID: <22243.patch.d947e16966b2@nixpkgs.nixlore.dev>
In-Reply-To: <22243@nixpkgs.nixlore.dev>
References: <22243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22243/commits/d947e16966b22ff581bc50cebd663444f1bce64b
X-GitHub-Login: kquick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/hackage-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 276965d28d26..921e0f79cab0 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -35539,8 +35539,8 @@ self: {
      }:
      mkDerivation {
        pname = "brick";
-       version = "0.16";
-       sha256 = "ebc1dea2d4891e7a66d3b3ee965b6ed16c9ad74ab5143836fa7e1c81dc0c19ff";
+       version = "0.17";
+       #sha256 = "0s1v9dp75cskvcp1i9hk11b6f57dn65cz6ckhhkyvqhx7crb6749";
        libraryHaskellDepends = [
          base containers contravariant data-default deepseq dlist microlens
          microlens-mtl microlens-th stm template-haskell text text-zipper
