From: "kostspielig" <kostspielig@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bigwig-studio2: 2.4.3->2.5
Date: Sun, 10 Mar 2019 09:07:44 +0000
Message-ID: <57230.patch.3b4f54aa38e2@nixpkgs.nixlore.dev>
In-Reply-To: <57230@nixpkgs.nixlore.dev>
References: <57230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57230/commits/3b4f54aa38e2c459f8b9b53ea5cb662e203d13b3
X-GitHub-Login: kostspielig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to newever version
---
 pkgs/applications/audio/bitwig-studio/bitwig-studio2.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio2.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio2.nix
index 0b7adefb3056..065dd01c8626 100644
--- a/pkgs/applications/audio/bitwig-studio/bitwig-studio2.nix
+++ b/pkgs/applications/audio/bitwig-studio/bitwig-studio2.nix
@@ -3,11 +3,11 @@
 
 bitwig-studio1.overrideAttrs (oldAttrs: rec {
   name = "bitwig-studio-${version}";
-  version = "2.4.3";
+  version = "2.5";
 
   src = fetchurl {
     url    = "https://downloads.bitwig.com/stable/${version}/bitwig-studio-${version}.deb";
-    sha256 = "17754y4ni0zj9vjxl8ldivi33gdb0nk6sdlcmlpskgffrlx8di08";
+    sha256 = "1zkiz36lhck3qvl0cp0dq6pwbv4lx4sh9wh0ga92kx5zhvbjm098";
   };
 
   runtimeDependencies = [
