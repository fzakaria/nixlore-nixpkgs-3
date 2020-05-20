From: "Piper McCorkle" <piperswe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] minecraft: 2.1.13509 -> 2.1.14403
Date: Wed, 20 May 2020 00:22:54 +0000
Message-ID: <88218.patch.6806b649c429@nixpkgs.nixlore.dev>
In-Reply-To: <88218@nixpkgs.nixlore.dev>
References: <88218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88218/commits/6806b649c42916c34129575b567e2e8a18e68858
X-GitHub-Login: piperswe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/minecraft/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/minecraft/default.nix b/pkgs/games/minecraft/default.nix
index b29d672d0e7e..6347f7ca74d4 100644
--- a/pkgs/games/minecraft/default.nix
+++ b/pkgs/games/minecraft/default.nix
@@ -86,11 +86,11 @@ in
  stdenv.mkDerivation rec {
   pname = "minecraft-launcher";
 
-  version = "2.1.13509";
+  version = "2.1.14403";
 
   src = fetchurl {
     url = "https://launcher.mojang.com/download/linux/x86_64/minecraft-launcher_${version}.tar.gz";
-    sha256 = "1f7b4gr2cnnf6wgxdz38215v31664q2pw00yibb3cjp8a9irvs47";
+    sha256 = "086c8rqica0wrin7kj8mj6vqxyyx1gzq31a0hz4lhg0k4fs8z21g";
   };
 
   icon = fetchurl {
