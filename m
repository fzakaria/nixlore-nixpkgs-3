From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stylua: 2.6.0 -> 2.7.0
Date: Mon, 14 Dec 2026 08:40:58 +0000
Message-ID: <602238.patch.a16886c9682b@nixpkgs.nixlore.dev>
In-Reply-To: <602238@nixpkgs.nixlore.dev>
References: <602238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602238/commits/a16886c9682b753842b7fbb4b24783cf3f9348b6
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/johnnymorganz/stylua/compare/v2.6.0...v2.7.0

Changelog: https://github.com/johnnymorganz/stylua/blob/v2.7.0/CHANGELOG.md
---
 pkgs/by-name/st/stylua/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stylua/package.nix b/pkgs/by-name/st/stylua/package.nix
index b36d8f1dfd5d..5c81e06f22b2 100644
--- a/pkgs/by-name/st/stylua/package.nix
+++ b/pkgs/by-name/st/stylua/package.nix
@@ -14,16 +14,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stylua";
-  version = "2.6.0";
+  version = "2.7.0";
 
   src = fetchFromGitHub {
     owner = "johnnymorganz";
     repo = "stylua";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-kaJXpW3dGICg1S180OY9eqHwVZUfvhMdV2yYwEWdSdI=";
+    sha256 = "sha256-3rmNzAcA0OMAZcG3LfGuzucf8pv5FpXLX+dKGDPbv4Q=";
   };
 
-  cargoHash = "sha256-zHPzpbBKCcZt3M5hdJYurdbmcAs7KMm5k59GNJ6U3cA=";
+  cargoHash = "sha256-Z9jAagJbPxJwKcRX6JV6gDh9QwYbt35SK7YxjKZqzpc=";
 
   # remove cargo config so it can find the linker on aarch64-unknown-linux-gnu
   postPatch = ''
