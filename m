From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apache-jena: 6.3.0 -> 6.4.0
Date: Sun, 20 Dec 2026 17:36:03 +0000
Message-ID: <605136.patch.20fe9d07f97c@nixpkgs.nixlore.dev>
In-Reply-To: <605136@nixpkgs.nixlore.dev>
References: <605136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605136/commits/20fe9d07f97cc4a640dbdba83eff5c5e02742f03
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apache-jena/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ap/apache-jena/package.nix b/pkgs/by-name/ap/apache-jena/package.nix
index bafc3b209cfa..833dff5e323a 100644
--- a/pkgs/by-name/ap/apache-jena/package.nix
+++ b/pkgs/by-name/ap/apache-jena/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "apache-jena";
-  version = "6.3.0";
+  version = "6.4.0";
 
   src = fetchurl {
     url = "mirror://apache/jena/binaries/apache-jena-${finalAttrs.version}.tar.gz";
-    hash = "sha256-QwOe1EtV7O6AEHIsuRApe0LV/TIcgGQu1Hcy/nFsrg8=";
+    hash = "sha256-lAwAdIalzghasZf1tyaMflWk0JHX/xBlAqXqBd1bb5I=";
   };
 
   nativeBuildInputs = [
