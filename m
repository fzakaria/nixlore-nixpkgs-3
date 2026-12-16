From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tone3000: 0.0.12 -> 0.0.14
Date: Wed, 16 Dec 2026 23:02:23 +0000
Message-ID: <603443.patch.92edf22f0f6f@nixpkgs.nixlore.dev>
In-Reply-To: <603443@nixpkgs.nixlore.dev>
References: <603443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603443/commits/92edf22f0f6fcf91f45eb323664d4366d6655169
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tone3000/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/to/tone3000/package.nix b/pkgs/by-name/to/tone3000/package.nix
index 344f8b9e0d88..d45b496d0d03 100644
--- a/pkgs/by-name/to/tone3000/package.nix
+++ b/pkgs/by-name/to/tone3000/package.nix
@@ -51,7 +51,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "tone3000";
-  version = "0.0.12";
+  version = "0.0.14";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -171,15 +171,15 @@ stdenv.mkDerivation (finalAttrs: {
     sources = {
       x86_64-linux = fetchurl {
         url = "https://github.com/tone-3000/tone3000-plugin/releases/download/v${finalAttrs.version}/TONE3000-v${finalAttrs.version}-linux-x64.tar.gz";
-        hash = "sha256-xF6l1k5u75kbFPGIOkJJ7RqIMlPbGp2fBgXgVAq6X8c=";
+        hash = "sha256-pJjGmfWtSVdMnt02VPkVQ9NzXN7kD/sFsgGwCrsK364=";
       };
       aarch64-linux = fetchurl {
         url = "https://github.com/tone-3000/tone3000-plugin/releases/download/v${finalAttrs.version}/TONE3000-v${finalAttrs.version}-linux-aarch64.tar.gz";
-        hash = "sha256-BpKfpy23VbUAYTbMTouv25lb+9pE1tAVUvxIU7lGlek=";
+        hash = "sha256-f4b9/Sp/3d2j0R3plvEnAmaZESlqStQdQR+1InCX3U0=";
       };
       aarch64-darwin = fetchurl {
         url = "https://github.com/tone-3000/tone3000-plugin/releases/download/v${finalAttrs.version}/TONE3000-v${finalAttrs.version}-macos-universal.pkg";
-        hash = "sha256-wfCUYVIgdjheQGDKqb9YOvtqbKlhVay1tSco2KImb6c=";
+        hash = "sha256-gDy/l9msoDpy5xCpoINmeDKKTQSMWs19BFhczx6iLPA=";
       };
     };
     updateScript = nix-update-script {
