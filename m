From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasm-pack: 0.15.1 -> 0.15.2
Date: Fri, 18 Dec 2026 13:22:12 +0000
Message-ID: <604212.patch.00cea165a189@nixpkgs.nixlore.dev>
In-Reply-To: <604212@nixpkgs.nixlore.dev>
References: <604212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604212/commits/00cea165a189f86cd6e98cafeecdaf36e5521ab0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8d4987ee618344bcdd03f0ec4778789f197e53c7)
---
 pkgs/by-name/wa/wasm-pack/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wasm-pack/package.nix b/pkgs/by-name/wa/wasm-pack/package.nix
index fb3c59e1596f..7f774b49b015 100644
--- a/pkgs/by-name/wa/wasm-pack/package.nix
+++ b/pkgs/by-name/wa/wasm-pack/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wasm-pack";
-  version = "0.15.1";
+  version = "0.15.2";
 
   src = fetchFromGitHub {
     owner = "wasm-bindgen";
     repo = "wasm-pack";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ixtvG3V/SRwfGiyhlX7L/tCx/GU5EdY36/ticFWRpeM=";
+    hash = "sha256-gkvJGBkymZhMl0MY73otbj+e3wzSoqWMe9D7Yw7TfmU=";
   };
 
-  cargoHash = "sha256-XdNmuUXctBqp30Xtei1lrw6M6wL5hcN2XAmTMJGo6AE=";
+  cargoHash = "sha256-6pjLSwn+otrLDegu6oitnQxJbdaW32jcqbUpFmb+yfE=";
 
   nativeBuildInputs = [
     cmake
