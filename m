From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] psst: 0-unstable-2026-08-18 -> 0-unstable-2026-12-21
Date: Sat, 12 Dec 2026 10:03:25 +0000
Message-ID: <601229.patch.18996fe86656@nixpkgs.nixlore.dev>
In-Reply-To: <601229@nixpkgs.nixlore.dev>
References: <601229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601229/commits/18996fe86656a7e748d940d2c1767185a7a55dc4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/psst/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ps/psst/package.nix b/pkgs/by-name/ps/psst/package.nix
index 03302efe4745..44a98a2f3d22 100644
--- a/pkgs/by-name/ps/psst/package.nix
+++ b/pkgs/by-name/ps/psst/package.nix
@@ -33,16 +33,16 @@ let
 in
 rustPlatform.buildRustPackage {
   pname = "psst";
-  version = "0-unstable-2026-08-18";
+  version = "0-unstable-2026-12-21";
 
   src = fetchFromGitHub {
     owner = "jpochyla";
     repo = "psst";
-    rev = "3c3621aa79f820c737dd899e7e359b1359292466";
-    hash = "sha256-+Wh4dhlfF/hQhDoe/ixoYvA2yVlgUygEgMbeUgWVAG4=";
+    rev = "8f7da607c39d9eb1eab9c8481a3ea8ca52c7a344";
+    hash = "sha256-6nPhUbMLS+bSGnrDuxc6h+TVgkTiMr8NV78JXKPkcuI=";
   };
 
-  cargoHash = "sha256-sJX5iMPXsKE9UmD+WOAYqWTTouSzmiDbZppPtMoGue8=";
+  cargoHash = "sha256-EKX8DDcS3ndNmGSSIb8NPZVgxQx02MtSjWdTDRYdiVY=";
 
   # specify the subdirectory of the binary crate to build from the workspace
   buildAndTestSubdir = "psst-gui";
