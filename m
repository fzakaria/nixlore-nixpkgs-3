From: "ilyamiro" <ilyamiro.work@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/28] ski: 0.7.1 -> 0.7.2
Date: Sat, 31 Oct 2026 20:47:02 +0000
Message-ID: <581531.patch.f4b715e5bd62@nixpkgs.nixlore.dev>
In-Reply-To: <581531@nixpkgs.nixlore.dev>
References: <581531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581531/commits/f4b715e5bd62590a39aff955732d743a22975b5d
X-GitHub-Login: ilyamiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031204702.Y6GLNEVdakc2MvE56P62gNIn7Z_1NYnAugOhHZHRGjA@z>

---
 pkgs/by-name/sk/ski/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sk/ski/package.nix b/pkgs/by-name/sk/ski/package.nix
index d83388d8edd2..7e01d54cbd3a 100644
--- a/pkgs/by-name/sk/ski/package.nix
+++ b/pkgs/by-name/sk/ski/package.nix
@@ -46,7 +46,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ski";
-  version = "0.7.1";
+  version = "0.7.2";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -55,10 +55,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ilyamiro";
     repo = "Ski";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/4EvdYr3Eotk+4skVFNHXLQ5fGmMyeueh6t6lz2Dz/E=";
+    hash = "sha256-h/uu1jEFvH7A/Q+ZXqDJ+6I7FlaQ7UqKJ9+b3UuhG/Y=";
   };
 
-  cargoHash = "sha256-xxOu18/fwuqFp2GMHhet96gQy0COQphRdKHXaySTMfQ=";
+  cargoHash = "sha256-cig5suU7kZE4PntVFglWvTCau8gS/616HJe/POuha4E=";
 
   nativeBuildInputs = [
     pkg-config
