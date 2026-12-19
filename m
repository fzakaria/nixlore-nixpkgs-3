From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/48] libusb-compat-0_1: 0.1.8 -> 0.1.9
Date: Sat, 19 Dec 2026 12:59:25 +0000
Message-ID: <604641.patch.b357230f4fad@nixpkgs.nixlore.dev>
In-Reply-To: <604641@nixpkgs.nixlore.dev>
References: <604641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604641/commits/b357230f4fad4d1ec41353ad2846ec758076de91
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219125925.vSIjRVmtTcvpQZ6E9Cq7TqAnrHD273riSNZ9zLLYzPM@z>

Changes: https://github.com/libusb/libusb-compat-0.1/releases/tag/v0.1.9
---
 pkgs/development/libraries/libusb-compat/0.1.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libusb-compat/0.1.nix b/pkgs/development/libraries/libusb-compat/0.1.nix
index 19dd40ba78c0..57bbda096b97 100644
--- a/pkgs/development/libraries/libusb-compat/0.1.nix
+++ b/pkgs/development/libraries/libusb-compat/0.1.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation rec {
   pname = "libusb-compat";
-  version = "0.1.8";
+  version = "0.1.9";
 
   outputs = [
     "out"
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
     owner = "libusb";
     repo = "libusb-compat-0.1";
     rev = "v${version}";
-    hash = "sha256-pAPERYSxoc47gwpPUoMkrbK8TOXyx03939vlFN0hHRg=";
+    hash = "sha256-F501lakQfJsqms0/531/jQmYoexMfROjvjEroy+ktZ0=";
   };
 
   patches = lib.optional stdenv.hostPlatform.isMusl ./fix-headers.patch;
