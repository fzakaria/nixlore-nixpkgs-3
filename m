From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bottom: 0.15.0 -> 0.16.0
Date: Fri, 25 Dec 2026 12:41:23 +0000
Message-ID: <607202.patch.73e0891df929@nixpkgs.nixlore.dev>
In-Reply-To: <607202@nixpkgs.nixlore.dev>
References: <607202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607202/commits/73e0891df929c577e1b1863e3ea72b83367ed223
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ClementTsang/bottom/compare/0.15.0...0.16.0

Changelog: https://github.com/ClementTsang/bottom/blob/0.16.0/CHANGELOG.md
---
 pkgs/by-name/bo/bottom/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bo/bottom/package.nix b/pkgs/by-name/bo/bottom/package.nix
index b8a74de8b24b..c5e72eb3f57d 100644
--- a/pkgs/by-name/bo/bottom/package.nix
+++ b/pkgs/by-name/bo/bottom/package.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bottom";
-  version = "0.15.0";
+  version = "0.16.0";
 
   src = fetchFromGitHub {
     owner = "ClementTsang";
     repo = "bottom";
     tag = finalAttrs.version;
-    hash = "sha256-m3acD03z5wYJqziFEOdBAAzA9EqbL99N/H8YQMBWrMI=";
+    hash = "sha256-cYDqVHf2BjhDGnqzhDnK6gXEcNsEVih6MW0X3j832xU=";
   };
 
-  cargoHash = "sha256-vsVFTkIX5YcMF2HOs2ykcr/9DPnka2uL29WlYnXYjtU=";
+  cargoHash = "sha256-Bn3l9b122R8L1Q/ygHQbU2APbDNElLmeP9tH/89TKnU=";
 
   nativeBuildInputs = [
     autoAddDriverRunpath
