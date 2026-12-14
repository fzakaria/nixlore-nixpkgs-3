From: "axodentally" <24368475+Axolord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] teamviewer: 15.84.7 -> 15.84.8
Date: Mon, 14 Dec 2026 19:38:49 +0000
Message-ID: <602438.patch.30a47835c2df@nixpkgs.nixlore.dev>
In-Reply-To: <602438@nixpkgs.nixlore.dev>
References: <602438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602438/commits/30a47835c2df4c58d79ec069aebeb266e8f5e4db
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 46ce67a1d8149e268241562d7266e4a7001d88ea)
---
 pkgs/by-name/te/teamviewer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/teamviewer/package.nix b/pkgs/by-name/te/teamviewer/package.nix
index b840d4b240dc..9ed81413e608 100644
--- a/pkgs/by-name/te/teamviewer/package.nix
+++ b/pkgs/by-name/te/teamviewer/package.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     "out"
     "dev"
   ];
-  version = "15.84.7";
+  version = "15.84.8";
 
   src =
     let
@@ -41,11 +41,11 @@ stdenv.mkDerivation (finalAttrs: {
     {
       x86_64-linux = fetchurl {
         url = "${base_url}/teamviewer_${finalAttrs.version}_amd64.deb";
-        hash = "sha256-k9y6KcCTCxzlsLM14OCBUPsuDaI/T5nCHENGwOzIF8o=";
+        hash = "sha256-bJM7E3tWighO7BKdkgPBQ02JLacrGhCgwEK/0Ny73h8=";
       };
       aarch64-linux = fetchurl {
         url = "${base_url}/teamviewer_${finalAttrs.version}_arm64.deb";
-        hash = "sha256-hXxVseYjJYd4NiRIIm1JOHy6WfK8cvmplANZBtT22vI=";
+        hash = "sha256-JlKm7cwBsBqCMQda8GJtfEy37tmVFhuEBuqN4SO6rJQ=";
       };
     }
     .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
