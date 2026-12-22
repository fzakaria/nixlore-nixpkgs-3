From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quakespasm: 0.97.0 -> 0.97.1
Date: Tue, 22 Dec 2026 12:48:37 +0000
Message-ID: <605973.patch.23b031181968@nixpkgs.nixlore.dev>
In-Reply-To: <605973@nixpkgs.nixlore.dev>
References: <605973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605973/commits/23b031181968080f871dc0378bb42f5d53728c96
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quakespasm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/quakespasm/package.nix b/pkgs/by-name/qu/quakespasm/package.nix
index 63fa1e9e8b93..eac9978f3807 100644
--- a/pkgs/by-name/qu/quakespasm/package.nix
+++ b/pkgs/by-name/qu/quakespasm/package.nix
@@ -22,11 +22,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "quakespasm";
-  version = "0.97.0";
+  version = "0.97.1";
 
   src = fetchurl {
     url = "mirror://sourceforge/quakespasm/quakespasm-${finalAttrs.version}.tar.gz";
-    hash = "sha256-nhs4uRypizaVERQ2Egnc/eqE3JyOX5c3ET0z/m9/woQ=";
+    hash = "sha256-YkOTy7KN7I1nq7TBr9i9Hw/129ZlRV5Q8SO1+xxp+XM=";
   };
 
   sourceRoot = "quakespasm-${finalAttrs.version}/Quake";
