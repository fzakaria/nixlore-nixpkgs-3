From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] questdb: 10.2.0 -> 10.4.0
Date: Fri, 11 Dec 2026 13:35:57 +0000
Message-ID: <600803.patch.5f572646382d@nixpkgs.nixlore.dev>
In-Reply-To: <600803@nixpkgs.nixlore.dev>
References: <600803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600803/commits/5f572646382dd8a39e8ede12c8149dcba0c16ee5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/questdb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/questdb/package.nix b/pkgs/by-name/qu/questdb/package.nix
index b3b81a1cccd4..1eaf46c4513b 100644
--- a/pkgs/by-name/qu/questdb/package.nix
+++ b/pkgs/by-name/qu/questdb/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "questdb";
-  version = "10.2.0";
+  version = "10.4.0";
 
   src = fetchurl {
     url = "https://github.com/questdb/questdb/releases/download/${finalAttrs.version}/questdb-${finalAttrs.version}-no-jre-bin.tar.gz";
-    hash = "sha256-BJmHgfvfP7lvERLj++j9IoQ/SQvKRqts4rNRxIIjVJg=";
+    hash = "sha256-zTcFxXbMsl7WFA60ToiHsOTuxCup9AQFafywDNbqBPk=";
   };
 
   nativeBuildInputs = [
