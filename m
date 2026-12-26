From: "gothpony" <373143378+ihatemicroslop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] hyprgraphics: 0.8.0 -> 0.9.0
Date: Sat, 26 Dec 2026 15:26:02 +0000
Message-ID: <607674.patch.13306e8ead0d@nixpkgs.nixlore.dev>
In-Reply-To: <607674@nixpkgs.nixlore.dev>
References: <607674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607674/commits/13306e8ead0d39bdf5178e0d361fbdff0e91c002
X-GitHub-Login: ihatemicroslop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprgraphics/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hyprgraphics/package.nix b/pkgs/by-name/hy/hyprgraphics/package.nix
index b17b8ad370bb..aa0d5b92c42e 100644
--- a/pkgs/by-name/hy/hyprgraphics/package.nix
+++ b/pkgs/by-name/hy/hyprgraphics/package.nix
@@ -23,13 +23,13 @@
 
 gcc16Stdenv.mkDerivation (finalAttrs: {
   pname = "hyprgraphics";
-  version = "0.8.0";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "hyprgraphics";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AbJVB88enocK6i0rtpWI/qodiyurre5bal710sAFj+A=";
+    hash = "sha256-K3WFTR5hacIUCPsOskmv60CYUO7yzChZ9zZuozNYCJ0=";
   };
 
   nativeBuildInputs = [
