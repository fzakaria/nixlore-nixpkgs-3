From: "Lukas Gierth" <lukas.gierth@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] purple-ssh: 3.35.1 -> 3.35.2
Date: Fri, 18 Dec 2026 08:26:54 +0000
Message-ID: <604098.patch.f16b04654234@nixpkgs.nixlore.dev>
In-Reply-To: <604098@nixpkgs.nixlore.dev>
References: <604098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604098/commits/f16b04654234228c788b463d07f25c1e5abc6a2e
X-GitHub-Login: lukasgierth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/purple-ssh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pu/purple-ssh/package.nix b/pkgs/by-name/pu/purple-ssh/package.nix
index eb9111f98b43..ecb2d96b5d56 100644
--- a/pkgs/by-name/pu/purple-ssh/package.nix
+++ b/pkgs/by-name/pu/purple-ssh/package.nix
@@ -14,7 +14,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "purple-ssh";
-  version = "3.35.1";
+  version = "3.35.2";
 
   __structuredAttrs = true;
   # mockito's tests bind a local socket.
@@ -24,10 +24,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "erickochen";
     repo = "purple";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8krGreWSa8Qz8PUKr0LWWgYDTBQBRnAJwBXMVe8b1K0=";
+    hash = "sha256-fc1qW/WScyE4e+sg1XsXwj3xCjEPsIgmrodwCHH06Xg=";
   };
 
-  cargoHash = "sha256-1at+hULawjqAmsegdYPOuZn+zWVUpWMn5rErfUsOPAQ=";
+  cargoHash = "sha256-CR7aUqHRFP6P5FkUE4Z9xMOFxU0ZZ7NT1g26ofcmAoQ=";
 
   nativeBuildInputs = [
     installShellFiles
