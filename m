From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] comrak: 1.3.0 -> 1.4.0
Date: Sat, 19 Dec 2026 12:27:53 +0000
Message-ID: <604625.patch.337be552d31a@nixpkgs.nixlore.dev>
In-Reply-To: <604625@nixpkgs.nixlore.dev>
References: <604625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604625/commits/337be552d31a4ed04d78820cb8fa1fdf09cd1da9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/comrak/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/comrak/package.nix b/pkgs/by-name/co/comrak/package.nix
index c4e391f80c28..4edb159e3de4 100644
--- a/pkgs/by-name/co/comrak/package.nix
+++ b/pkgs/by-name/co/comrak/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "comrak";
-  version = "1.3.0";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "kivikakk";
     repo = "comrak";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-3jlHYjyAUNoUDBwL6x+AB8fD4HtfwPSt5DEU3mfcRnY=";
+    sha256 = "sha256-S6XD580ak0/N42o6m6kgcahU2h3gZ9vPR7sWY5f+5aA=";
   };
 
-  cargoHash = "sha256-rK8VP2yZPcQ9eMXUBXtgxQ4e8N+yKebiXZctfosyvII=";
+  cargoHash = "sha256-7Lq5wBcFBPuCRcOWSUro1Y4BRIKGInLgN530yV2GMgs=";
 
   nativeBuildInputs = [ pkg-config ];
 
