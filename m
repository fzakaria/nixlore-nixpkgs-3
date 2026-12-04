From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] morgen: 4.1.4 -> 4.6.1
Date: Fri, 04 Dec 2026 04:21:38 +0000
Message-ID: <597331.patch.3eb5cf8460d7@nixpkgs.nixlore.dev>
In-Reply-To: <597331@nixpkgs.nixlore.dev>
References: <597331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597331/commits/3eb5cf8460d7fd5a2b56b505d7ff41ae1eaa856a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/morgen/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/morgen/package.nix b/pkgs/by-name/mo/morgen/package.nix
index e4464564c5f9..f300d4eaf11f 100644
--- a/pkgs/by-name/mo/morgen/package.nix
+++ b/pkgs/by-name/mo/morgen/package.nix
@@ -16,12 +16,12 @@
 
 stdenv.mkDerivation rec {
   pname = "morgen";
-  version = "4.1.4";
+  version = "4.6.1";
 
   src = fetchurl {
     name = "morgen-${version}.deb";
     url = "https://dl.todesktop.com/210203cqcj00tw1/versions/${version}/linux/deb";
-    hash = "sha256-Z66Ug3qk26tUjhmwC7zZXxk6JzPrzxqk3ATtwfvJEvs=";
+    hash = "sha256-MoVblXhu9j2AKS+W3UYXggefwwctUUZ1egXOY/YhSE0=";
   };
 
   nativeBuildInputs = [
