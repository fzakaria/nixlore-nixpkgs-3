From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] nono: 0.83.0 -> 0.84.0
Date: Mon, 21 Dec 2026 21:34:07 +0000
Message-ID: <605724.patch.5243ebc57e93@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/5243ebc57e9317791d0d5fe656874449ef8cd0a1
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nolabs-ai/nono/compare/v0.83.0...v0.84.0

Changelog: https://github.com/nolabs-ai/nono/blob/refs/tags/v0.84.0/CHANGELOG.md
---
 pkgs/by-name/no/nono/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/no/nono/package.nix b/pkgs/by-name/no/nono/package.nix
index f845d4e436ac..fd9ae001f75c 100644
--- a/pkgs/by-name/no/nono/package.nix
+++ b/pkgs/by-name/no/nono/package.nix
@@ -17,7 +17,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nono";
-  version = "0.83.0";
+  version = "0.84.0";
 
   __darwinAllowLocalNetworking = true; # required for tests
 
@@ -25,9 +25,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "nolabs-ai";
     repo = "nono";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YSCMlB8Nnas+yk7hNN7FOs/yy3BCAR1jlV2y6yvyZT4=";
+    hash = "sha256-CP9B06YtSbQZpbEtaksgNIW7JIxC5a8Az/hPWiv4dD0=";
   };
-  cargoHash = "sha256-2qkodJHG7quyeenznJ95az9ieDzrJ8VHXwycNfQbFjE=";
+  cargoHash = "sha256-ZrejWtUt1NKX4CFGHDqVBAOR8rugScy6uzmtGF1TZ+g=";
 
   nativeBuildInputs = [
     pkg-config
