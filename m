From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] shadps4: 0.22.0 -> 0.22.5
Date: Sat, 02 Jan 2027 13:55:33 +0000
Message-ID: <610628.patch.0de6ae854560@nixpkgs.nixlore.dev>
In-Reply-To: <610628@nixpkgs.nixlore.dev>
References: <610628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610628/commits/0de6ae85456037591176d6b29257a13f0b1969a4
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/shadps4-emu/shadPS4/releases/tag/v.0.22.5
Diff: https://github.com/shadps4-emu/shadPS4/compare/v.0.22.0...v.0.22.5

Signed-off-by: Ryan Omasta <git@ryand.ca>
---
 pkgs/by-name/sh/shadps4/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shadps4/package.nix b/pkgs/by-name/sh/shadps4/package.nix
index 744b73ef3a95..e842141abf49 100644
--- a/pkgs/by-name/sh/shadps4/package.nix
+++ b/pkgs/by-name/sh/shadps4/package.nix
@@ -62,13 +62,13 @@
 
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "shadps4";
-  version = "0.22.0";
+  version = "0.22.5";
 
   src = fetchFromGitHub {
     owner = "shadps4-emu";
     repo = "shadPS4";
     tag = "v.${finalAttrs.version}";
-    hash = "sha256-sK8VFFEEaT4nEA2RzSC10pIths3IOUL3UW16t1D3Syc=";
+    hash = "sha256-L1M6DpUlEqhtaJ0B3phl9OY5M/jUIDZhp9QOzzYuo4g=";
 
     postCheckout = ''
       git -C "$out" rev-parse --short=8 HEAD > $out/COMMIT
