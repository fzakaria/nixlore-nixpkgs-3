From: "Gabriel Matozo" <gabrielmatozoo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] chore: treefmt gronx derivation
Date: Sun, 20 Dec 2026 13:43:57 +0000
Message-ID: <605067.patch.ecb49b23e395@nixpkgs.nixlore.dev>
In-Reply-To: <605067@nixpkgs.nixlore.dev>
References: <605067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605067/commits/ecb49b23e395494415f2f339defbb7df0486d8b7
X-GitHub-Login: GabrielMatozo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220134357._xfvRn8xeLpfRwhKp4qp0nEYep49EmuIwvveiGyGDo8@z>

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
 
