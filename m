From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vesktop: 1.7.2 -> 1.7.3
Date: Tue, 29 Dec 2026 10:39:16 +0000
Message-ID: <608872.patch.498edf4cbaef@nixpkgs.nixlore.dev>
In-Reply-To: <608872@nixpkgs.nixlore.dev>
References: <608872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608872/commits/498edf4cbaefaf82b9c22a488aa64715d07b838d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b56fba0d558fe52d73e2439584c037ffa1d2a60c)
---
 pkgs/by-name/ve/vesktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
index 5574a0d76e1e..2a68cfc0a4cf 100644
--- a/pkgs/by-name/ve/vesktop/package.nix
+++ b/pkgs/by-name/ve/vesktop/package.nix
@@ -34,13 +34,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "vesktop";
-  version = "1.7.2";
+  version = "1.7.3";
 
   src = fetchFromGitHub {
     owner = "Vencord";
     repo = "Vesktop";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-BvUcoCNUj+O5Qs3V2V4hvZJI6RwcxfmwmPFNYNQXX4U=";
+    hash = "sha256-8TvMUCv4qdqd4mGCbBNwnlY4TlJEBwkcfJWhlZoOBHg=";
   };
 
   pnpmDeps = fetchPnpmDeps {
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     pnpm = pnpm_12;
     fetcherVersion = 5;
-    hash = "sha256-sPc/crZsQM2CNmCiwnxWKLDNMk/Vnsaao97NrUnwdow=";
+    hash = "sha256-pzRa7KNcW5Neh0ojh0jRI6GFk8eSSyS1cAjLJnj8jJE=";
   };
 
   nativeBuildInputs = [
