From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdg-desktop-portal-xapp: 1.2.3 -> 1.2.4
Date: Tue, 15 Dec 2026 12:57:16 +0000
Message-ID: <602761.patch.587032a5a70c@nixpkgs.nixlore.dev>
In-Reply-To: <602761@nixpkgs.nixlore.dev>
References: <602761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602761/commits/587032a5a70c294550a7b85d934f9d6a5c6e3c63
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xd/xdg-desktop-portal-xapp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xd/xdg-desktop-portal-xapp/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-xapp/package.nix
index 4f5c1bdcfd8c..5a15fc8c71b9 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal-xapp/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal-xapp/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xdg-desktop-portal-xapp";
-  version = "1.2.3";
+  version = "1.2.4";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "xdg-desktop-portal-xapp";
     rev = finalAttrs.version;
-    hash = "sha256-XknrK1k619FCmOZYJuaThtRTdl9dyw6Yh7ZKid+rg3Y=";
+    hash = "sha256-iqKvQ+O5WAmPUP5hVCqJW3+GHIEMzVTDD2gR24GMbbk=";
   };
 
   nativeBuildInputs = [
