From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vesktop: 1.7.2 -> 1.7.3
Date: Mon, 28 Dec 2026 02:06:00 +0000
Message-ID: <608300.patch.b56fba0d558f@nixpkgs.nixlore.dev>
In-Reply-To: <608300@nixpkgs.nixlore.dev>
References: <608300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608300/commits/b56fba0d558fe52d73e2439584c037ffa1d2a60c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vesktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
index 03e7a8e25a83..18bf5fcb20a7 100644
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
