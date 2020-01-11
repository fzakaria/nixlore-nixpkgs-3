From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] anbox: python -> python2
Date: Sat, 11 Jan 2020 23:12:40 +0000
Message-ID: <77535.patch.f4faba9d907f@nixpkgs.nixlore.dev>
In-Reply-To: <77535@nixpkgs.nixlore.dev>
References: <77535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77535/commits/f4faba9d907f5a8278c24de84a4a34e39ec5391c
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/anbox/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/anbox/default.nix b/pkgs/os-specific/linux/anbox/default.nix
index 0012c3de9897..3a99cdc21d2b 100644
--- a/pkgs/os-specific/linux/anbox/default.nix
+++ b/pkgs/os-specific/linux/anbox/default.nix
@@ -14,7 +14,7 @@
 , properties-cpp
 , protobuf
 , protobufc
-, python
+, python2
 , lxc
 , writeText
 , writeScript
@@ -60,7 +60,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     cmake pkgconfig dbus boost libcap gtest systemd mesa glib
-    SDL2 SDL2_image protobuf protobufc properties-cpp lxc python
+    SDL2 SDL2_image protobuf protobufc properties-cpp lxc python2
     libGL
   ];
 
