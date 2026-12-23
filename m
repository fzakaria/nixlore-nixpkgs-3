From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quarkus: 4.0.2 -> 4.0.2.1
Date: Wed, 23 Dec 2026 10:34:24 +0000
Message-ID: <606346.patch.53b560737f5b@nixpkgs.nixlore.dev>
In-Reply-To: <606346@nixpkgs.nixlore.dev>
References: <606346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606346/commits/53b560737f5be0bf68ae8f824973c611d0db0407
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quarkus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/quarkus/package.nix b/pkgs/by-name/qu/quarkus/package.nix
index 60b4a44219ea..5db12930a2f7 100644
--- a/pkgs/by-name/qu/quarkus/package.nix
+++ b/pkgs/by-name/qu/quarkus/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "quarkus-cli";
-  version = "4.0.2";
+  version = "4.0.2.1";
 
   src = fetchurl {
     url = "https://github.com/quarkusio/quarkus/releases/download/${finalAttrs.version}/quarkus-cli-${finalAttrs.version}.tar.gz";
-    hash = "sha256-PTrxmIkfP/kYWWrk0YjWbc0JNKsrZETICuz6dgjo04A=";
+    hash = "sha256-a/FTXmiKGNnMqjZcYlvPiQj8Dbma1DYiqlJ0IuCBdnk=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
