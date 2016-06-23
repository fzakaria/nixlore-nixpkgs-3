From: "Rahul Gopinath" <rahul@gopinath.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] ue4: mark as broken
Date: Thu, 23 Jun 2016 18:19:28 +0000
Message-ID: <16462.patch.83ea4818a56f@nixpkgs.nixlore.dev>
In-Reply-To: <16462@nixpkgs.nixlore.dev>
References: <16462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16462/commits/83ea4818a56ffe4ddc8d4bc16e15d2fb87dfd192
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source code is no longer available as the repository
https://github.com/EpicGames/UnrealEngine has been deleted.
---
 pkgs/games/ue4/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/ue4/default.nix b/pkgs/games/ue4/default.nix
index ac14c40f52b8..fa28dcefa5e0 100644
--- a/pkgs/games/ue4/default.nix
+++ b/pkgs/games/ue4/default.nix
@@ -78,5 +78,6 @@ stdenv.mkDerivation rec {
     license = stdenv.lib.licenses.unfree;
     platforms = stdenv.lib.platforms.linux;
     maintainers = [ stdenv.lib.maintainers.puffnfresh ];
+    broken = true;
   };
 }
