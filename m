From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tombi: 1.12.6 -> 1.12.10
Date: Mon, 28 Dec 2026 09:02:01 +0000
Message-ID: <608393.patch.4363a73bb4d4@nixpkgs.nixlore.dev>
In-Reply-To: <608393@nixpkgs.nixlore.dev>
References: <608393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608393/commits/4363a73bb4d48c0532b58ec5ce8bc119eef5a57a
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tombi-toml/tombi/compare/v1.12.6...v1.12.10
---
 pkgs/by-name/to/tombi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/tombi/package.nix b/pkgs/by-name/to/tombi/package.nix
index 56e4da70c110..511ca92e4a6f 100644
--- a/pkgs/by-name/to/tombi/package.nix
+++ b/pkgs/by-name/to/tombi/package.nix
@@ -9,7 +9,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tombi";
-  version = "1.12.6";
+  version = "1.12.10";
 
   __structuredAttrs = true;
 
@@ -17,7 +17,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "tombi-toml";
     repo = "tombi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-k9CLiVr0dUfDR2Tlkx/018ArzaE8oFaBxcRAdFgvd3Y=";
+    hash = "sha256-J3+5fKxXOSUyx4NUra9sFyEXLqX3TqQ5XrO3HNyV5VI=";
   };
 
   # Tests relies on the presence of network
@@ -26,7 +26,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--package"
     "tombi-cli"
   ];
-  cargoHash = "sha256-12EssIg614whrXQc1plvNBBKHuZdlzq8yNbZ0dUyaSE=";
+  cargoHash = "sha256-hOLFYl6NvlwE+eWNSquXGogbvavhkwl9TfgvUE4qW2o=";
 
   postPatch = ''
     substituteInPlace Cargo.toml \
