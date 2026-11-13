From: "Lukas Gierth" <lukas.gierth@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] purple-ssh: 3.34.2 -> 3.35.0
Date: Fri, 13 Nov 2026 09:06:14 +0000
Message-ID: <587566.patch.da45f1709211@nixpkgs.nixlore.dev>
In-Reply-To: <587566@nixpkgs.nixlore.dev>
References: <587566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587566/commits/da45f17092113f3ab04589320f7af490a949a786
X-GitHub-Login: lukasgierth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/erickochen/purple/releases/tag/v3.35.0
---
 pkgs/by-name/pu/purple-ssh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pu/purple-ssh/package.nix b/pkgs/by-name/pu/purple-ssh/package.nix
index f104253556d2..5fd90c942f18 100644
--- a/pkgs/by-name/pu/purple-ssh/package.nix
+++ b/pkgs/by-name/pu/purple-ssh/package.nix
@@ -14,7 +14,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "purple-ssh";
-  version = "3.34.2";
+  version = "3.35.0";
 
   __structuredAttrs = true;
   # mockito's tests bind a local socket.
@@ -24,10 +24,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "erickochen";
     repo = "purple";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-om3KNppxM7c3hcc/tGkXcRTrZMX6ft8PAqU9m2zGcog=";
+    hash = "sha256-VaAlNwoylHwqZb8n9a5q88ZipPb533M0Dmsk5d4jpL8=";
   };
 
-  cargoHash = "sha256-Oq6LN3wzSO5vdbYJ82q6RlfgJtbtYC8BIWVXjmkf0N8=";
+  cargoHash = "sha256-fp3cILjkDFWj0ouhebbwEejceNGc9uRR2JO0OwlGLWg=";
 
   nativeBuildInputs = [
     installShellFiles
