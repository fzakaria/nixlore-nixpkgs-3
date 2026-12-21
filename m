From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuxedo: 2026.8.1 -> 2026.12.1
Date: Mon, 21 Dec 2026 15:24:29 +0000
Message-ID: <605582.patch.ed878a10b070@nixpkgs.nixlore.dev>
In-Reply-To: <605582@nixpkgs.nixlore.dev>
References: <605582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605582/commits/ed878a10b0703616c3878e5da26c3f9ceea822dd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tuxedo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tu/tuxedo/package.nix b/pkgs/by-name/tu/tuxedo/package.nix
index 6cf106729694..76a0bf6fb472 100644
--- a/pkgs/by-name/tu/tuxedo/package.nix
+++ b/pkgs/by-name/tu/tuxedo/package.nix
@@ -9,17 +9,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tuxedo";
-  version = "2026.8.1";
+  version = "2026.12.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "webstonehq";
     repo = "tuxedo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-E7zjvg5EMBq9hDjILKsNHb7ig90DcS28x/db8v0b5x0=";
+    hash = "sha256-tI56uZem454l98EsUupQZj/hJvt7UhALjlEHYIc3Lxc=";
   };
 
-  cargoHash = "sha256-UpSIqUA+mJe31m2Oo6P1ZXvV9+fi90fUYg7OWWts2Js=";
+  cargoHash = "sha256-/gdVgpAV83AGAV/LGc83tGg9EiHD0bZ7H3t+AMytiCA=";
 
   nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
