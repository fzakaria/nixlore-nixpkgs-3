From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sysbench: 1.0.17 -> 1.0.18
Date: Sun, 03 Nov 2019 09:20:45 +0000
Message-ID: <72685.patch.412d0a9f2f38@nixpkgs.nixlore.dev>
In-Reply-To: <72685@nixpkgs.nixlore.dev>
References: <72685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72685/commits/412d0a9f2f3863ad3c305e36953362261d1d9e4c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/sysbench/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/misc/sysbench/default.nix b/pkgs/development/tools/misc/sysbench/default.nix
index 8076925f29b0..1c513d6047d2 100644
--- a/pkgs/development/tools/misc/sysbench/default.nix
+++ b/pkgs/development/tools/misc/sysbench/default.nix
@@ -2,7 +2,7 @@
 , libaio }:
 
 stdenv.mkDerivation {
-  name = "sysbench-1.0.17";
+  name = "sysbench-1.0.18";
 
   nativeBuildInputs = [ autoreconfHook pkgconfig ];
   buildInputs = [ vim libmysqlclient libaio ];
@@ -10,8 +10,8 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "akopytov";
     repo = "sysbench";
-    rev = "1.0.17";
-    sha256 = "02i9knvp0bjw6ri848xxiy2dbww2xv70nah9yn67a6zgw617hwa6";
+    rev = "1.0.18";
+    sha256 = "1r6lkyfp65xqklj1rdfw551srqqyak144agi8x3wjz3wmsbqls19";
   };
 
   meta = {
