From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] labwc-tweaks: 0.1.0 -> 0.3.0
Date: Mon, 21 Dec 2026 15:24:20 +0000
Message-ID: <605581.patch.b86b09542eb7@nixpkgs.nixlore.dev>
In-Reply-To: <605581@nixpkgs.nixlore.dev>
References: <605581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605581/commits/b86b09542eb79ac6070fb4a414ae44cd21b87f05
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/labwc/labwc-tweaks/compare/0.1.0...0.3.0
---
 pkgs/by-name/la/labwc-tweaks/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/labwc-tweaks/package.nix b/pkgs/by-name/la/labwc-tweaks/package.nix
index fa7e18588bac..259fcc6fe652 100644
--- a/pkgs/by-name/la/labwc-tweaks/package.nix
+++ b/pkgs/by-name/la/labwc-tweaks/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "labwc-tweaks";
-  version = "0.1.0";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "labwc";
     repo = "labwc-tweaks";
     tag = finalAttrs.version;
-    hash = "sha256-himbdQ3cu+9NnbO5mYOKh30WIp55lSIkwvHAC89IzC8=";
+    hash = "sha256-qnvvyBZI23LWt8Ggd9/+LEeS5MOpvfLWcZh9b2rdjdM=";
   };
 
   nativeBuildInputs = [
