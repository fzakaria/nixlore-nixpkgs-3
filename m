From: "rnhmjoj" <micheleguerinirocco@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] zimg: 2.2.1 -> 2.3
Date: Mon, 31 Oct 2016 22:17:19 +0000
Message-ID: <20031.patch.16cc856c27c6@nixpkgs.nixlore.dev>
In-Reply-To: <20031@nixpkgs.nixlore.dev>
References: <20031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20031/commits/16cc856c27c669cacab6e7f6a2b2adacd760b98f
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/zimg/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/zimg/default.nix b/pkgs/development/libraries/zimg/default.nix
index 9e8de5a5aace..d1d0735e46d2 100644
--- a/pkgs/development/libraries/zimg/default.nix
+++ b/pkgs/development/libraries/zimg/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec{
   name = "zimg-${version}";
-  version = "2.2.1";
+  version = "2.3";
 
   src = fetchFromGitHub {
     owner = "sekrit-twc";
     repo  = "zimg";
-    rev    = "e88b156fdd6d5ae647bfc68a30e86d14f214764d";
-    sha256 = "1hb35pm9ykdyhg71drd59yy29d154m2r1mr8ikyzpi3knanjn23a";
+    rev    = "9cbe9b0de66a690bdd142bae0e656e27c1f50ade";
+    sha256 = "1qj5fr8ghgnyfjzdvgkvplicqsgyp05g3pvsdrg9yivvx32291hp";
   };
 
   buildInputs = [ autoreconfHook ];
