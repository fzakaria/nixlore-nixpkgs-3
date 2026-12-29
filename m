From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libblake3: 1.8.8 -> 1.8.9
Date: Tue, 29 Dec 2026 18:42:58 +0000
Message-ID: <609057.patch.a27150ef82a9@nixpkgs.nixlore.dev>
In-Reply-To: <609057@nixpkgs.nixlore.dev>
References: <609057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609057/commits/a27150ef82a96e36e2438729dd6be8d0de0c10c2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229184258.x-pwPQAo4tZ76HJ6jiUfA6DX88qZ01VQ3JY1vE5tXJs@z>

---
 pkgs/by-name/li/libblake3/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libblake3/package.nix b/pkgs/by-name/li/libblake3/package.nix
index 320a26a43656..fcba296fc626 100644
--- a/pkgs/by-name/li/libblake3/package.nix
+++ b/pkgs/by-name/li/libblake3/package.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libblake3";
-  version = "1.8.8";
+  version = "1.8.9";
 
   outputs = [
     "out"
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "BLAKE3-team";
     repo = "BLAKE3";
     tag = finalAttrs.version;
-    hash = "sha256-l8pLuZVy9U9NyiwCpC9W9XS052eHwiHAcozuPjxNKHE=";
+    hash = "sha256-cDeCznJ7dc78hDvkZat2Fl0Z4WS6SVI4Y4vue/qQ1gI=";
   };
 
   sourceRoot = finalAttrs.src.name + "/c";
