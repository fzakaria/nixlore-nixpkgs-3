From: "dfjay" <mail@dfjay.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aerospace: 0.21.3-Beta -> 0.22.2-Beta
Date: Sun, 13 Dec 2026 11:28:20 +0000
Message-ID: <601806.patch.bc3d3dc91a58@nixpkgs.nixlore.dev>
In-Reply-To: <601806@nixpkgs.nixlore.dev>
References: <601806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601806/commits/bc3d3dc91a58f29bc6d6b7cf49339a4ba6453f7b
X-GitHub-Login: dfjay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/nikitabobko/AeroSpace/releases/tag/v0.22.0-Beta
Changelog: https://github.com/nikitabobko/AeroSpace/releases/tag/v0.22.1-Beta
Changelog: https://github.com/nikitabobko/AeroSpace/releases/tag/v0.22.2-Beta
Assisted-by: Pi (OpenAI GPT-6.3 Astra)
---
 pkgs/by-name/ae/aerospace/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ae/aerospace/package.nix b/pkgs/by-name/ae/aerospace/package.nix
index 9bdabc913321..598d60c433c5 100644
--- a/pkgs/by-name/ae/aerospace/package.nix
+++ b/pkgs/by-name/ae/aerospace/package.nix
@@ -11,14 +11,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "aerospace";
-  version = "0.21.3-Beta";
+  version = "0.22.2-Beta";
 
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchzip {
     url = "https://github.com/nikitabobko/AeroSpace/releases/download/v${finalAttrs.version}/AeroSpace-v${finalAttrs.version}.zip";
-    hash = "sha256-JHXtF3IKUbge7z2cMBi4L9IruiByNPCIKugLe4ymvys=";
+    hash = "sha256-PbgebZC5nGBblF8GXYKSwKXoHVmeGRRuc/ts4+gpLcE=";
   };
 
   # Stripping replaces the signature on the vendor-signed app.
