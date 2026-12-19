From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] termscp: 1.2.2 -> 1.2.3
Date: Sat, 19 Dec 2026 00:56:39 +0000
Message-ID: <604465.patch.738e8575e4d0@nixpkgs.nixlore.dev>
In-Reply-To: <604465@nixpkgs.nixlore.dev>
References: <604465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604465/commits/738e8575e4d0d0b596f7b73a1cb5d13f9aca4e1c
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/termscp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/termscp/package.nix b/pkgs/by-name/te/termscp/package.nix
index 70326f3f9bc0..ba946b294431 100644
--- a/pkgs/by-name/te/termscp/package.nix
+++ b/pkgs/by-name/te/termscp/package.nix
@@ -13,16 +13,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "termscp";
-  version = "1.2.2";
+  version = "1.2.3";
 
   src = fetchFromGitHub {
     owner = "veeso";
     repo = "termscp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xH1ZWD3tl7e0bBgoTdbyQ5bHEzao2D3nNPEo3Qlp1ac=";
+    hash = "sha256-6lSoQbq++X1EQhgD1OEWasDzvBU3DFGOsmXvmihrCAo=";
   };
 
-  cargoHash = "sha256-xlIms/5NaxZjzPU76Ovln/XCtL9cFZFbjeiEceL8q0U=";
+  cargoHash = "sha256-6jEMEuEHpMA0kFXRWj/8g6rOiHIg9jSCRZAa7GFMwqA=";
 
   nativeBuildInputs = [ pkg-config ];
 
