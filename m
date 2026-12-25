From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nickel: 1.18.0 -> 1.19.0
Date: Fri, 25 Dec 2026 13:29:17 +0000
Message-ID: <607217.patch.a5453eba5ca1@nixpkgs.nixlore.dev>
In-Reply-To: <607217@nixpkgs.nixlore.dev>
References: <607217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607217/commits/a5453eba5ca1bf058899e195c0be46d366c866f9
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nickel-lang/nickel/compare/1.18.0...1.19.0

Changelog: https://github.com/nickel-lang/nickel/blob/1.19.0/RELEASES.md
---
 pkgs/by-name/ni/nickel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nickel/package.nix b/pkgs/by-name/ni/nickel/package.nix
index fb3691331116..9bb13fba50e5 100644
--- a/pkgs/by-name/ni/nickel/package.nix
+++ b/pkgs/by-name/ni/nickel/package.nix
@@ -16,16 +16,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nickel";
-  version = "1.18.0";
+  version = "1.19.0";
 
   src = fetchFromGitHub {
     owner = "nickel-lang";
     repo = "nickel";
     tag = finalAttrs.version;
-    hash = "sha256-9os/QtFNL8zobOmg5V09Op8/P43YS6qpQh1qcHqXbgE=";
+    hash = "sha256-ko3pNFuYrM2tgKq3aPiKaNiV8r8J2GWlGtYvGsFHHQ4=";
   };
 
-  cargoHash = "sha256-0zrxOPWKP0Yz0og9UZtiiyNJtB4mwIKz1fi++wwm7oE=";
+  cargoHash = "sha256-wkjcM0JJ0C/VV4NNHYWsHnWUpG8rVuq47BNly9zEBNw=";
 
   cargoBuildFlags = [
     "--package"
