From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ultrastardx: 2026.12.0 -> 2026.12.1
Date: Sat, 19 Dec 2026 18:52:10 +0000
Message-ID: <604757.patch.5500c6f2a271@nixpkgs.nixlore.dev>
In-Reply-To: <604757@nixpkgs.nixlore.dev>
References: <604757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604757/commits/5500c6f2a27180814776b49569847ca7906055b1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ul/ultrastardx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ul/ultrastardx/package.nix b/pkgs/by-name/ul/ultrastardx/package.nix
index bb9924fc84c9..53f02cbd2d4a 100644
--- a/pkgs/by-name/ul/ultrastardx/package.nix
+++ b/pkgs/by-name/ul/ultrastardx/package.nix
@@ -46,13 +46,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ultrastardx";
-  version = "2026.12.0";
+  version = "2026.12.1";
 
   src = fetchFromGitHub {
     owner = "UltraStar-Deluxe";
     repo = "USDX";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-5rRWKigUmqqaxOQ4mU81gk2LiXUIRuwIG+TRCmZ7UDA=";
+    hash = "sha256-sFTqoxEIT4nULF4Nb444G9XbBjtR1ln4WInvYXmt2Pk=";
   };
 
   nativeBuildInputs = [
