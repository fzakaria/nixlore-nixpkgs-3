From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-limit: 0.0.13 -> 0.0.14
Date: Fri, 25 Dec 2026 09:05:11 +0000
Message-ID: <607154.patch.e1220bac7854@nixpkgs.nixlore.dev>
In-Reply-To: <607154@nixpkgs.nixlore.dev>
References: <607154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607154/commits/e1220bac7854b467f460bf4c2f0d6e7bd646ba6e
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/cargo-limit/cargo-limit/compare/0.0.13...0.0.14

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ca/cargo-limit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-limit/package.nix b/pkgs/by-name/ca/cargo-limit/package.nix
index 46a79557c186..cfc653e37d43 100644
--- a/pkgs/by-name/ca/cargo-limit/package.nix
+++ b/pkgs/by-name/ca/cargo-limit/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-limit";
-  version = "0.0.13";
+  version = "0.0.14";
 
   src = fetchFromGitHub {
     owner = "cargo-limit";
     repo = "cargo-limit";
     tag = finalAttrs.version;
-    sha256 = "sha256-mtVH+jvB2S/TLv+hpWXlwux13VTI6aKrXwnSbgRPSas=";
+    sha256 = "sha256-H9HGh6nP/MGeSnheGF5PnmIWetS+g4FRgDtTa3I6qfo=";
   };
 
-  cargoHash = "sha256-FQJ5DpA7vKtviwtYfmmvY50vMY21QsJk+9pi0iX9eWY=";
+  cargoHash = "sha256-AWcmzq949PYNg3f3BdNPVz+OKMo6G23jZlHtorJwaac=";
 
   cargoTestFlags = [
     "--lib"
