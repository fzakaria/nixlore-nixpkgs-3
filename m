From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] etcher: 1.5.60 -> 1.5.83
Date: Sat, 02 May 2020 08:22:10 +0000
Message-ID: <86554.patch.188dbde2b877@nixpkgs.nixlore.dev>
In-Reply-To: <86554@nixpkgs.nixlore.dev>
References: <86554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86554/commits/188dbde2b87713ded24d77190301d2a8af0373bf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/etcher/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/etcher/default.nix b/pkgs/tools/misc/etcher/default.nix
index 4944600108ae..ee1f10ef7dd5 100644
--- a/pkgs/tools/misc/etcher/default.nix
+++ b/pkgs/tools/misc/etcher/default.nix
@@ -18,7 +18,7 @@ let
   ];
 
   sha256 = {
-    "x86_64-linux" = "0zb9j34dz7ybjix018bm8g0b6kilw9300q4ahcm22p0ggg528dh7";
+    "x86_64-linux" = "15g8545j42pqj6k44g41x5rwc9mc3csq0sr1vp0f7cas1nlfa5ha";
     "i686-linux" = "0wsv4mvwrvsaz1pwiqs94b3854h5l8ff2dbb1ybxmvwjbfrkdcqc";
   }."${stdenv.system}";
 
@@ -29,7 +29,7 @@ let
 
 in stdenv.mkDerivation rec {
   pname = "etcher";
-  version = "1.5.60";
+  version = "1.5.83";
 
   src = fetchurl {
     url = "https://github.com/balena-io/etcher/releases/download/v${version}/balena-etcher-electron_${version}_${arch}.deb";
