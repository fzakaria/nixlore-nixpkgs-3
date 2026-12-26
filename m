From: "Christopher Kaster" <me@atomicptr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] odin: dev-2026-12 -> dev-2026-12a
Date: Sat, 26 Dec 2026 09:47:03 +0000
Message-ID: <607574.patch.edd1c8aeee5a@nixpkgs.nixlore.dev>
In-Reply-To: <607574@nixpkgs.nixlore.dev>
References: <607574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607574/commits/edd1c8aeee5aed9a77beecd63916eaad9e62c931
X-GitHub-Login: atomicptr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226094703.FF7cgiMZ9VMihd7zL_LBc80FSTFoq-sr_TxKoCoOEDY@z>

---
 pkgs/by-name/od/odin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/od/odin/package.nix b/pkgs/by-name/od/odin/package.nix
index 4008742e1a0b..d04ec1efec37 100644
--- a/pkgs/by-name/od/odin/package.nix
+++ b/pkgs/by-name/od/odin/package.nix
@@ -25,13 +25,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "odin";
-  version = "dev-2026-12";
+  version = "dev-2026-12a";
 
   src = fetchFromGitHub {
     owner = "odin-lang";
     repo = "Odin";
     tag = finalAttrs.version;
-    hash = "sha256-vtEJDHyL4KaWIBpb34ASsuxYTCMrytqBqAgBq4C8IRc=";
+    hash = "sha256-YwA1mcy+RvB54RU5K/JXuLK/tSL3L3UrEm9O+gJXRlw=";
   };
 
   patches = [
