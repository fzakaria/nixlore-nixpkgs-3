From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.beetle-psx: 0-unstable-2026-12-11 -> 0-unstable-2026-12-23
Date: Wed, 23 Dec 2026 21:46:06 +0000
Message-ID: <606657.patch.56f5c6123538@nixpkgs.nixlore.dev>
In-Reply-To: <606657@nixpkgs.nixlore.dev>
References: <606657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606657/commits/56f5c61235384f133e24b8bd06983cbf8d5f2d2c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/beetle-psx.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/beetle-psx.nix b/pkgs/by-name/li/libretroPackages/cores/beetle-psx.nix
index 9d9ffe0ad9b9..637e74d00ee2 100644
--- a/pkgs/by-name/li/libretroPackages/cores/beetle-psx.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/beetle-psx.nix
@@ -8,13 +8,13 @@
 }:
 mkLibretroCore {
   core = "mednafen-psx" + lib.optionalString withHw "-hw";
-  version = "0-unstable-2026-12-11";
+  version = "0-unstable-2026-12-23";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "beetle-psx-libretro";
-    rev = "fc934583efbb799a79ff90c952e8d9740fc1f1ac";
-    hash = "sha256-6siXUZ6W0LfBJHomFj2pdvU6pMR/YhPmYDJ/SamyA4A=";
+    rev = "66c6c1ad246ff449590515eca3c64343f7febd01";
+    hash = "sha256-fkunCTe/U39VWElYSpCif22hK2Au688XqUgTUIf9pWw=";
   };
 
   extraBuildInputs = lib.optionals withHw [
