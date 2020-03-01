From: "Noel Kwan" <noelkwan1998@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minecraft-launcher: fix broken url
Date: Sun, 01 Mar 2020 18:01:45 +0000
Message-ID: <81450.patch.5ae3eac1814b@nixpkgs.nixlore.dev>
In-Reply-To: <81450@nixpkgs.nixlore.dev>
References: <81450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81450/commits/5ae3eac1814be4360b4e832641f0cbe1bbed2d08
X-GitHub-Login: kwannoel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/minecraft/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/minecraft/default.nix b/pkgs/games/minecraft/default.nix
index 5bc2157a70bf..0a4ae3ee0653 100644
--- a/pkgs/games/minecraft/default.nix
+++ b/pkgs/games/minecraft/default.nix
@@ -87,8 +87,8 @@ in
   version = "2.1.11314";
 
   src = fetchurl {
-    url = "https://launcher.mojang.com/download/linux/x86_64/minecraft-launcher_${version}.tar.gz";
-    sha256 = "1wd3zh91zamlpgnqlk7sq3xja2g5qz34amy4v8yhdxkhj79plwhg";
+    url = "https://launcher.mojang.com/download/Minecraft.tar.gz";
+    sha256 = "1cd0mpxqmci3m3y1xh5nbx68z69v0x1jyzc07siwfbxqkrlrddj9";
   };
 
   icon = fetchurl {
