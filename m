From: "uralbash" <root@uralbash.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Remove unnecessary imports
Date: Mon, 15 Apr 2019 12:09:00 +0000
Message-ID: <59600.patch.291ef727bf28@nixpkgs.nixlore.dev>
In-Reply-To: <59600@nixpkgs.nixlore.dev>
References: <59600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59600/commits/291ef727bf2848f0710d488d60113766c720d508
X-GitHub-Login: uralbash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/mxu11x0/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/mxu11x0/default.nix b/pkgs/os-specific/linux/mxu11x0/default.nix
index 5cc217f2ec0a..3097f813b87a 100644
--- a/pkgs/os-specific/linux/mxu11x0/default.nix
+++ b/pkgs/os-specific/linux/mxu11x0/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, pkgs, fetchurl, kernel }:
+{ stdenv, fetchurl, kernel }:
 
 stdenv.mkDerivation {
   name = "mxu11x0-1.4-${kernel.version}";
