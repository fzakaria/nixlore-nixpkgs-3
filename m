From: "dfjay" <mail@dfjay.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aerospace: 0.21.3-Beta -> 0.23.0-Beta
Date: Sun, 13 Dec 2026 11:28:20 +0000
Message-ID: <601806.patch.73129f837327@nixpkgs.nixlore.dev>
In-Reply-To: <601806@nixpkgs.nixlore.dev>
References: <601806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601806/commits/73129f83732727b888641a1ceee6ad9e8f5d3abf
X-GitHub-Login: dfjay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/nikitabobko/AeroSpace/releases/tag/v0.22.0-Beta
Changelog: https://github.com/nikitabobko/AeroSpace/releases/tag/v0.22.1-Beta
Changelog: https://github.com/nikitabobko/AeroSpace/releases/tag/v0.22.2-Beta
Changelog: https://github.com/nikitabobko/AeroSpace/releases/tag/v0.23.0-Beta
Assisted-by: Pi (OpenAI GPT-6.3 Astra)
---
 pkgs/by-name/ae/aerospace/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ae/aerospace/package.nix b/pkgs/by-name/ae/aerospace/package.nix
index 9bdabc913321..8b61516aa41b 100644
--- a/pkgs/by-name/ae/aerospace/package.nix
+++ b/pkgs/by-name/ae/aerospace/package.nix
@@ -11,14 +11,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "aerospace";
-  version = "0.21.3-Beta";
+  version = "0.23.0-Beta";
 
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchzip {
     url = "https://github.com/nikitabobko/AeroSpace/releases/download/v${finalAttrs.version}/AeroSpace-v${finalAttrs.version}.zip";
-    hash = "sha256-JHXtF3IKUbge7z2cMBi4L9IruiByNPCIKugLe4ymvys=";
+    hash = "sha256-4qrUipy0/Macwv6Pz3ByNPpT2m/kpl2kCj+QzeBvA44=";
   };
 
   # Stripping replaces the signature on the vendor-signed app.
