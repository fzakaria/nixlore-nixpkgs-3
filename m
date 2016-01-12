From: "Robert Glossop" <robgssp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dwarf-fortress: 0.40.24 -> 0.42.04
Date: Tue, 12 Jan 2016 16:32:58 +0000
Message-ID: <12338.patch.e1025d00dd0a@nixpkgs.nixlore.dev>
In-Reply-To: <12338@nixpkgs.nixlore.dev>
References: <12338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12338/commits/e1025d00dd0aa18192cb7021741b969014d4179d
X-GitHub-Login: robgssp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/dwarf-fortress/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/dwarf-fortress/default.nix b/pkgs/games/dwarf-fortress/default.nix
index ad2733df079d..79e5aaff4f73 100644
--- a/pkgs/games/dwarf-fortress/default.nix
+++ b/pkgs/games/dwarf-fortress/default.nix
@@ -11,8 +11,8 @@
 }:
 
 let
-  baseVersion = "40";
-  patchVersion = "24";
+  baseVersion = "42";
+  patchVersion = "04";
   srcs = {
     df_unfuck = fetchgit {
       url = "https://github.com/svenstaro/dwarf_fortress_unfuck";
@@ -28,7 +28,7 @@ let
 
     df = fetchurl {
       url = "http://www.bay12games.com/dwarves/df_${baseVersion}_${patchVersion}_linux.tar.bz2";
-      sha256 = "0d4jrs45qj89vq9mjg7fxxhis7zivvb0vzjpmkk274b778kccdys";
+      sha256 = "1ki4g47cx539lv9kx15h28fmqsx55sz5hcj2q5yf7avpnklgg0gj";
     };
   };
 
