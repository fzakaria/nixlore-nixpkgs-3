From: "Ben Sima" <ben@bsima.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] urbit: 0.6.0 -> 0.7.1
Date: Sat, 02 Feb 2019 23:25:18 +0000
Message-ID: <55100.patch.024863457b09@nixpkgs.nixlore.dev>
In-Reply-To: <55100@nixpkgs.nixlore.dev>
References: <55100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55100/commits/024863457b09e8843d20a0704ebf25b9b28c7e8c
X-GitHub-Login: bsima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/urbit/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/urbit/default.nix b/pkgs/misc/urbit/default.nix
index e356e83436dd..81c9e83d17e9 100644
--- a/pkgs/misc/urbit/default.nix
+++ b/pkgs/misc/urbit/default.nix
@@ -4,13 +4,13 @@
 
 stdenv.mkDerivation rec {
   name = "urbit-${version}";
-  version = "0.6.0";
+  version = "0.7.1";
 
   src = fetchFromGitHub {
     owner = "urbit";
     repo = "urbit";
-    rev = "urbit-${version}";
-    sha256 = "158mz6c6y5z1b6piid8hvrl5mcqh8q1ny185gz51jayia51azmgs";
+    rev = "v${version}";
+    sha256 = "1p0x5vdxibwygzxgfg94r1y1vib3hbsm6n6mdw2fsqlb3s5vrbx8";
     fetchSubmodules = true;
   };
 
