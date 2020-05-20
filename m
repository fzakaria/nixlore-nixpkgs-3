From: "Piper McCorkle" <contact@piperswe.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] minecraft: set platforms
Date: Wed, 20 May 2020 00:22:56 +0000
Message-ID: <88218.patch.b4fa9575afb6@nixpkgs.nixlore.dev>
In-Reply-To: <88218@nixpkgs.nixlore.dev>
References: <88218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88218/commits/b4fa9575afb6f98ae38a5674f577d2ecce9cefd6
X-GitHub-Login: piperswe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/minecraft/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/minecraft/default.nix b/pkgs/games/minecraft/default.nix
index 2e48726e5e9d..650bb223c9af 100644
--- a/pkgs/games/minecraft/default.nix
+++ b/pkgs/games/minecraft/default.nix
@@ -143,6 +143,7 @@ stdenv.mkDerivation rec {
     homepage = "https://minecraft.net";
     maintainers = with maintainers; [ cpages ryantm infinisil ];
     license = licenses.unfree;
+    platforms = [ "x86_64-linux" ];
   };
 
   passthru.updateScript = ./update.sh;
