From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] purple-ssh: 3.35.0 -> 3.35.1
Date: Thu, 17 Dec 2026 03:50:07 +0000
Message-ID: <603499.patch.889f883f30df@nixpkgs.nixlore.dev>
In-Reply-To: <603499@nixpkgs.nixlore.dev>
References: <603499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603499/commits/889f883f30dfaa0812c2f1da20d882351031502f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/purple-ssh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pu/purple-ssh/package.nix b/pkgs/by-name/pu/purple-ssh/package.nix
index 5fd90c942f18..eb9111f98b43 100644
--- a/pkgs/by-name/pu/purple-ssh/package.nix
+++ b/pkgs/by-name/pu/purple-ssh/package.nix
@@ -14,7 +14,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "purple-ssh";
-  version = "3.35.0";
+  version = "3.35.1";
 
   __structuredAttrs = true;
   # mockito's tests bind a local socket.
@@ -24,10 +24,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "erickochen";
     repo = "purple";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VaAlNwoylHwqZb8n9a5q88ZipPb533M0Dmsk5d4jpL8=";
+    hash = "sha256-8krGreWSa8Qz8PUKr0LWWgYDTBQBRnAJwBXMVe8b1K0=";
   };
 
-  cargoHash = "sha256-fp3cILjkDFWj0ouhebbwEejceNGc9uRR2JO0OwlGLWg=";
+  cargoHash = "sha256-1at+hULawjqAmsegdYPOuZn+zWVUpWMn5rErfUsOPAQ=";
 
   nativeBuildInputs = [
     installShellFiles
