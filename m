From: "gothpony" <373143378+ihatemicroslop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] hyprtoolkit: 0.8.0 -> 0.9.0
Date: Sat, 26 Dec 2026 15:26:03 +0000
Message-ID: <607674.patch.b355ff2f89df@nixpkgs.nixlore.dev>
In-Reply-To: <607674@nixpkgs.nixlore.dev>
References: <607674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607674/commits/b355ff2f89df3619796ce05b1cbb8d9308651a60
X-GitHub-Login: ihatemicroslop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprtoolkit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hyprtoolkit/package.nix b/pkgs/by-name/hy/hyprtoolkit/package.nix
index 5564e51e88a2..b011aa77844f 100644
--- a/pkgs/by-name/hy/hyprtoolkit/package.nix
+++ b/pkgs/by-name/hy/hyprtoolkit/package.nix
@@ -20,13 +20,13 @@
 
 gcc16Stdenv.mkDerivation (finalAttrs: {
   pname = "hyprtoolkit";
-  version = "0.8.0";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "hyprtoolkit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lz0FiUWYaguQrIT2R3MKNiT5uQ+l8eclz9SRDWFMp9k=";
+    hash = "sha256-KqnPj15adIUNtD7LwJlPkgAt4LogIV5TPc2EjbbGdG0=";
   };
 
   nativeBuildInputs = [
