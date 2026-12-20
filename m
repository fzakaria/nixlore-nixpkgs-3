From: "Gabriel Matozo" <gabrielmatozoo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] gronx: format derivation
Date: Sun, 20 Dec 2026 13:43:57 +0000
Message-ID: <605067.patch.bc308e697d43@nixpkgs.nixlore.dev>
In-Reply-To: <605067@nixpkgs.nixlore.dev>
References: <605067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605067/commits/bc308e697d4388324127fb4b2cc1a4d81620003d
X-GitHub-Login: GabrielMatozo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220134357.i9k-UVzIRStl0JxTOnrMjk_X27vTwzeeyE9ioNiH-hc@z>

---
 pkgs/by-name/gr/gronx/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gr/gronx/package.nix b/pkgs/by-name/gr/gronx/package.nix
index 34ca12295a39..4751380b02d5 100644
--- a/pkgs/by-name/gr/gronx/package.nix
+++ b/pkgs/by-name/gr/gronx/package.nix
@@ -20,7 +20,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoLock.lockFile = ./Cargo.lock;
 
-  buildFeatures = [ "completions" "man" ];
+  buildFeatures = [
+    "completions"
+    "man"
+  ];
 
   nativeBuildInputs = [ installShellFiles ];
 
