From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] shadps4-qtlauncher: 0-unstable-2026-12-12 -> 0-unstable-2027-01-01
Date: Sat, 02 Jan 2027 13:55:34 +0000
Message-ID: <610628.patch.d04266110bd5@nixpkgs.nixlore.dev>
In-Reply-To: <610628@nixpkgs.nixlore.dev>
References: <610628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610628/commits/d04266110bd59f21e161315f2e8f80bde01264af
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/shadps4-emu/shadps4-qtlauncher/compare/77f474e451028bb06db0e8e27f8a570e2ee58b4c...62f31195bc32d7992863eb5702a7da86651d5622

Signed-off-by: Ryan Omasta <git@ryand.ca>
---
 pkgs/by-name/sh/shadps4-qtlauncher/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sh/shadps4-qtlauncher/package.nix b/pkgs/by-name/sh/shadps4-qtlauncher/package.nix
index a88bcb95d942..7ec7bc9623bb 100644
--- a/pkgs/by-name/sh/shadps4-qtlauncher/package.nix
+++ b/pkgs/by-name/sh/shadps4-qtlauncher/package.nix
@@ -17,13 +17,13 @@
 }:
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "shadps4-qtlauncher";
-  version = "0-unstable-2026-12-12";
+  version = "0-unstable-2027-01-01";
 
   src = fetchFromGitHub {
     owner = "shadps4-emu";
     repo = "shadps4-qtlauncher";
-    rev = "77f474e451028bb06db0e8e27f8a570e2ee58b4c";
-    hash = "sha256-+Fzi55NHk9WHfhR9KTg43pFwJ25M+32Tewii93c61nE=";
+    rev = "62f31195bc32d7992863eb5702a7da86651d5622";
+    hash = "sha256-Y8efz2UK/AFyoJ9uVmf4jU6wJxBXmAPi+Rf9jsixq8A=";
 
     postCheckout = ''
       git -C "$out" rev-parse --short=8 HEAD > $out/COMMIT
