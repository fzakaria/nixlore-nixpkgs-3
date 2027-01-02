From: "Chris Marchesi" <chrism@vancluevertech.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] egl-wayland2: remove vancluever from maintainers
Date: Sat, 02 Jan 2027 16:51:58 +0000
Message-ID: <610676.patch.cb6686e56524@nixpkgs.nixlore.dev>
In-Reply-To: <610676@nixpkgs.nixlore.dev>
References: <610676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610676/commits/cb6686e5652413e77f6b4f4a977178c0fa78738b
X-GitHub-Login: vancluever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eg/egl-wayland2/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/eg/egl-wayland2/package.nix b/pkgs/by-name/eg/egl-wayland2/package.nix
index d1d0fd687a6f..c1841a06a2d1 100644
--- a/pkgs/by-name/eg/egl-wayland2/package.nix
+++ b/pkgs/by-name/eg/egl-wayland2/package.nix
@@ -59,7 +59,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.asl20;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
-      vancluever
       ccicnce113424
     ];
   };
