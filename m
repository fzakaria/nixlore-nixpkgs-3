From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] ppsspp: 2.0 -> 2.0.1
Date: Sat, 21 Nov 2026 12:31:53 +0000
Message-ID: <591265.patch.1e960050a6c2@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/1e960050a6c273bdcbf0f28359aebfef39e8eb23
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121123153.ncWdqV7Ecl_PYKTmIMjZlBJsq4PhCUaRp4Yf2orgtTg@z>

---
 pkgs/by-name/pp/ppsspp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pp/ppsspp/package.nix b/pkgs/by-name/pp/ppsspp/package.nix
index f69ec917b5da..82a99e426bbf 100644
--- a/pkgs/by-name/pp/ppsspp/package.nix
+++ b/pkgs/by-name/pp/ppsspp/package.nix
@@ -28,14 +28,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ppsspp";
-  version = "2.0";
+  version = "2.0.1";
 
   src = fetchFromGitHub {
     owner = "hrydgard";
     repo = "ppsspp";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-xRaFRH1BvMO3gMxl6u0Baa0wDX4CUI2L+XsWSmB8oTE=";
+    hash = "sha256-zX4kR2D/qOr5VlIUFkCU7YgpLBu4TOiSktLWB6YbApY=";
   };
 
   nativeBuildInputs = [
