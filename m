From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clementine: 1.4.9 -> 1.4.11
Date: Mon, 28 Dec 2026 06:35:53 +0000
Message-ID: <608365.patch.d8b37f57dacf@nixpkgs.nixlore.dev>
In-Reply-To: <608365@nixpkgs.nixlore.dev>
References: <608365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608365/commits/d8b37f57dacf38294f254eaca8a74ce7a5414ca7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 63c75ddcff0e3d603412b370453843851ec05928)
---
 pkgs/by-name/cl/clementine/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clementine/package.nix b/pkgs/by-name/cl/clementine/package.nix
index 2b98550368e8..683ad92cb3e4 100644
--- a/pkgs/by-name/cl/clementine/package.nix
+++ b/pkgs/by-name/cl/clementine/package.nix
@@ -44,13 +44,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "clementine";
-  version = "1.4.9";
+  version = "1.4.11";
 
   src = fetchFromGitHub {
     owner = "clementine-player";
     repo = "Clementine";
     tag = finalAttrs.version;
-    hash = "sha256-FQfVddvY7lMd8LRq+XhM0OUvvxhDTCmpZVEqiPsMZV8=";
+    hash = "sha256-mleN9xbhzTWFX5msuMJDWrsIdxkoKuuPKCEkPMLoRrM=";
   };
 
   __structuredAttrs = true;
