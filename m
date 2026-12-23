From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] shadps4-qtlauncher: 0-unstable-2026-10-31 -> 0-unstable-2026-12-12
Date: Wed, 23 Dec 2026 23:26:32 +0000
Message-ID: <606698.patch.f01620e06ce1@nixpkgs.nixlore.dev>
In-Reply-To: <606698@nixpkgs.nixlore.dev>
References: <606698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606698/commits/f01620e06ce1249239d9cb74eb5c47dc5d27c6cd
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/shadps4-emu/shadps4-qtlauncher/compare/24fd1248155dcfce61437b0ec0a3b0a4d0320386...77f474e451028bb06db0e8e27f8a570e2ee58b4c

Signed-off-by: Ryan Omasta <git@ryand.ca>
---
 pkgs/by-name/sh/shadps4-qtlauncher/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sh/shadps4-qtlauncher/package.nix b/pkgs/by-name/sh/shadps4-qtlauncher/package.nix
index c921639718e5..a88bcb95d942 100644
--- a/pkgs/by-name/sh/shadps4-qtlauncher/package.nix
+++ b/pkgs/by-name/sh/shadps4-qtlauncher/package.nix
@@ -17,13 +17,13 @@
 }:
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "shadps4-qtlauncher";
-  version = "0-unstable-2026-10-31";
+  version = "0-unstable-2026-12-12";
 
   src = fetchFromGitHub {
     owner = "shadps4-emu";
     repo = "shadps4-qtlauncher";
-    rev = "24fd1248155dcfce61437b0ec0a3b0a4d0320386";
-    hash = "sha256-dajvffIAnw+h7smyA/sK7Fv2aTW0/3UdDaF9lRtt5L4=";
+    rev = "77f474e451028bb06db0e8e27f8a570e2ee58b4c";
+    hash = "sha256-+Fzi55NHk9WHfhR9KTg43pFwJ25M+32Tewii93c61nE=";
 
     postCheckout = ''
       git -C "$out" rev-parse --short=8 HEAD > $out/COMMIT
