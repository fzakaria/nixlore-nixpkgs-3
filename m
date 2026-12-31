From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] comrak: 1.4.0 -> 1.5.0
Date: Thu, 31 Dec 2026 20:50:06 +0000
Message-ID: <609951.patch.1bce8fb21c2d@nixpkgs.nixlore.dev>
In-Reply-To: <609951@nixpkgs.nixlore.dev>
References: <609951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609951/commits/1bce8fb21c2da558f5e9eb45c9f0d51bcf9c1b08
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/comrak/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/comrak/package.nix b/pkgs/by-name/co/comrak/package.nix
index 4edb159e3de4..0a5a868e6ffc 100644
--- a/pkgs/by-name/co/comrak/package.nix
+++ b/pkgs/by-name/co/comrak/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "comrak";
-  version = "1.4.0";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "kivikakk";
     repo = "comrak";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-S6XD580ak0/N42o6m6kgcahU2h3gZ9vPR7sWY5f+5aA=";
+    sha256 = "sha256-AO5VbyO/MHt4NdKZRf73HTK+BL98p1oQ8JsDT2rUDvk=";
   };
 
-  cargoHash = "sha256-7Lq5wBcFBPuCRcOWSUro1Y4BRIKGInLgN530yV2GMgs=";
+  cargoHash = "sha256-d0bfXbKq5YohpKBqC/wsEO0FVErsunqTttlOFmt+Zg4=";
 
   nativeBuildInputs = [ pkg-config ];
 
