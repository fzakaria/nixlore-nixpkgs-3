From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nsgenbind: 0.9 -> 0.10
Date: Tue, 29 Dec 2026 00:56:27 +0000
Message-ID: <608754.patch.e23cf161bb93@nixpkgs.nixlore.dev>
In-Reply-To: <608754@nixpkgs.nixlore.dev>
References: <608754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608754/commits/e23cf161bb935b2b8e80e5ad87c3602ed34f60f5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ns/nsgenbind/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ns/nsgenbind/package.nix b/pkgs/by-name/ns/nsgenbind/package.nix
index b549aab3cbb6..b0e7bc1ccf95 100644
--- a/pkgs/by-name/ns/nsgenbind/package.nix
+++ b/pkgs/by-name/ns/nsgenbind/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nsgenbind";
-  version = "0.9";
+  version = "0.10";
 
   src = fetchurl {
     url = "https://download.netsurf-browser.org/libs/releases/nsgenbind-${finalAttrs.version}-src.tar.gz";
-    hash = "sha256-Iyzg9my8LD7tYoiuJt4sVnu/u8Adiw9vxsHBZJ1LOF0=";
+    hash = "sha256-uXQlGq+KbopGdjCErM/sCaby2nA70ylvZuMSAZND2dw=";
   };
 
   nativeBuildInputs = [
