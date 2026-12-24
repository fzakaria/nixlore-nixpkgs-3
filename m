From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] vivaldi: 8.3.4191.57 -> 8.3.4191.64
Date: Thu, 24 Dec 2026 09:41:37 +0000
Message-ID: <606832.patch.31240225e4ac@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/31240225e4ac86e391bccd48978f5d1a4b309560
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094137.D4UfN4Nb8-RAcXDtou4PC0o4GmEI8xJucAHd2HwFLjk@z>

(cherry picked from commit bc288a859ec3c2c6046dbdd0e0467900ed89a587)
---
 pkgs/by-name/vi/vivaldi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vi/vivaldi/package.nix b/pkgs/by-name/vi/vivaldi/package.nix
index 8e52367a3859..6dbb68d37fd2 100644
--- a/pkgs/by-name/vi/vivaldi/package.nix
+++ b/pkgs/by-name/vi/vivaldi/package.nix
@@ -66,7 +66,7 @@
 
 stdenv.mkDerivation rec {
   pname = "vivaldi";
-  version = "8.3.4191.57";
+  version = "8.3.4191.64";
 
   suffix =
     {
@@ -79,8 +79,8 @@ stdenv.mkDerivation rec {
     url = "https://downloads.vivaldi.com/stable/vivaldi-stable_${version}-1_${suffix}.deb";
     hash =
       {
-        aarch64-linux = "sha256-OmKEOXKS77BrNYCyuUeeBW338WfHFUngKsbyee8u1EU=";
-        x86_64-linux = "sha256-nwRt/jP66O4GgAtOoP+10hfVfjTrsyDRXOt9EvpBnKw=";
+        aarch64-linux = "sha256-l4268XzUBii38ikWBTq5qOd59H+a3HZ4cPorSQkrw08=";
+        x86_64-linux = "sha256-hQKJwvo8NTIH8/9O/8uI3nzeTjE0wynSrc0cJUbZsaM=";
       }
       .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
   };
