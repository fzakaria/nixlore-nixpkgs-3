From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] greenlight: 3.9.3 -> 3.9.5
Date: Thu, 31 Dec 2026 11:37:39 +0000
Message-ID: <609794.patch.2d491cf9b561@nixpkgs.nixlore.dev>
In-Reply-To: <609794@nixpkgs.nixlore.dev>
References: <609794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609794/commits/2d491cf9b56179057ab36d7df564cd8f84ca928a
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231113739.9WJkBkRksnuE8-EcNJG6d7-3eQkuBf6RinissGX3P2Q@z>

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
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
