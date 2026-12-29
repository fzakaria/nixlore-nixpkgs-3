From: "Lucas Hoffmann" <lucc@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvimpager: 0.14.0 -> 0.15.0
Date: Tue, 29 Dec 2026 16:27:16 +0000
Message-ID: <609000.patch.164103f5215a@nixpkgs.nixlore.dev>
In-Reply-To: <609000@nixpkgs.nixlore.dev>
References: <609000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609000/commits/164103f5215a58a7be31c37441dc85fbde34679e
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nv/nvimpager/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nv/nvimpager/package.nix b/pkgs/by-name/nv/nvimpager/package.nix
index 3d96eab314c3..d0a8171bf310 100644
--- a/pkgs/by-name/nv/nvimpager/package.nix
+++ b/pkgs/by-name/nv/nvimpager/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nvimpager";
-  version = "0.14.0";
+  version = "0.15.0";
 
   src = fetchFromGitHub {
     owner = "lucc";
     repo = "nvimpager";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-hwUI0DlkXveE+m4BkO8xEF/IARqSVk2E6tw07+UtnbA=";
+    sha256 = "sha256-XhAcQfUIlx58ta1p1LV/KcwGdnKNbh21NSkts8OwSF0=";
   };
 
   buildInputs = [
