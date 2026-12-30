From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] halo: 2.28.0 -> 2.28.2
Date: Wed, 30 Dec 2026 22:43:56 +0000
Message-ID: <609596.patch.8fa5f26f0682@nixpkgs.nixlore.dev>
In-Reply-To: <609596@nixpkgs.nixlore.dev>
References: <609596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609596/commits/8fa5f26f0682f1d3766ffec07657b6117d1a4a14
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/halo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/halo/package.nix b/pkgs/by-name/ha/halo/package.nix
index 53524a3d4b09..745ea4408f6a 100644
--- a/pkgs/by-name/ha/halo/package.nix
+++ b/pkgs/by-name/ha/halo/package.nix
@@ -8,10 +8,10 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "halo";
-  version = "2.28.0";
+  version = "2.28.2";
   src = fetchurl {
     url = "https://github.com/halo-dev/halo/releases/download/v${finalAttrs.version}/halo-${finalAttrs.version}.jar";
-    hash = "sha256-/fEyf5ValxtzOGhHHlqOPqwl9snbQUFRGgAAjYHRKAg=";
+    hash = "sha256-nyF5Ry2boBYpndafuaPOTQLYXmZ0WA55FAQoxn/rlhM=";
   };
 
   nativeBuildInputs = [
