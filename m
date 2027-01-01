From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] greenlight: 3.9.3 -> 3.9.5
Date: Fri, 01 Jan 2027 15:23:20 +0000
Message-ID: <610189.patch.6615d075c0f9@nixpkgs.nixlore.dev>
In-Reply-To: <610189@nixpkgs.nixlore.dev>
References: <610189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610189/commits/6615d075c0f9764e1e55bbb8fd96745d3e7d8dc7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit 2d491cf9b56179057ab36d7df564cd8f84ca928a)
---
 pkgs/by-name/gr/greenlight/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/greenlight/package.nix b/pkgs/by-name/gr/greenlight/package.nix
index ba619142bbe6..eeee1cef437b 100644
--- a/pkgs/by-name/gr/greenlight/package.nix
+++ b/pkgs/by-name/gr/greenlight/package.nix
@@ -20,7 +20,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "greenlight";
-  version = "3.9.3";
+  version = "3.9.5";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "bigbluebutton";
     repo = "greenlight";
     tag = "release-${finalAttrs.version}";
-    hash = "sha256-SuNgPguB1r17sEbOEskszgHuEaubNKnrzl/O+u6QxZg=";
+    hash = "sha256-f70oE8Ee8hA8DBVoULD0zJZjera+kTkPDkL+VJwTW9c=";
   };
 
   patches = [
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
-    hash = "sha256-tU/Bd7jlLkctI6AIN0eehjOr6A5nJ3ARRsA1ashVtyw=";
+    hash = "sha256-dpTMKTzOiB761gUy4tkcTjSsPgMtIlySghf36+Zg1h8=";
   };
 
   rubyEnv = bundlerEnv {
