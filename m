From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ni: 30.6.0 -> 30.7.0
Date: Thu, 31 Dec 2026 16:26:54 +0000
Message-ID: <609891.patch.d8db78db4b20@nixpkgs.nixlore.dev>
In-Reply-To: <609891@nixpkgs.nixlore.dev>
References: <609891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609891/commits/d8db78db4b2019c7773e02926803e347c5becb9a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/ni/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/ni/package.nix b/pkgs/by-name/ni/ni/package.nix
index adc85adab3f6..3e195cb409ec 100644
--- a/pkgs/by-name/ni/ni/package.nix
+++ b/pkgs/by-name/ni/ni/package.nix
@@ -15,13 +15,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ni";
-  version = "30.6.0";
+  version = "30.7.0";
 
   src = fetchFromGitHub {
     owner = "antfu-collective";
     repo = "ni";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yeaE2c/B9u1dCcbZt1Ap2slypI/mfBAPgILoLF4ndqg=";
+    hash = "sha256-fECQHUxiqlqebyWlyMl9pdHvXPGkGZCcd6MrX+Nvpzo=";
   };
 
   postPatch = ''
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-JAXq7hkhcqynYDH2OsVWBvFQBLFdGB5su806hGe54zM=";
+    hash = "sha256-fYqXEATMbGzguCbcSXrfBicSTFF+mkl9W0GkGCjShJM=";
   };
 
   nativeBuildInputs = [
