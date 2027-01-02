From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eventstat: 0.06.00 -> 0.06.01
Date: Sat, 02 Jan 2027 00:40:52 +0000
Message-ID: <610377.patch.53f9e71e53cf@nixpkgs.nixlore.dev>
In-Reply-To: <610377@nixpkgs.nixlore.dev>
References: <610377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610377/commits/53f9e71e53cf8803cfbcc6c1426ac1fdf78e8e08
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/eventstat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ev/eventstat/package.nix b/pkgs/by-name/ev/eventstat/package.nix
index 5cd57e92f705..186c43c89c06 100644
--- a/pkgs/by-name/ev/eventstat/package.nix
+++ b/pkgs/by-name/ev/eventstat/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "eventstat";
-  version = "0.06.00";
+  version = "0.06.01";
 
   src = fetchFromGitHub {
     owner = "ColinIanKing";
     repo = "eventstat";
     rev = "V${finalAttrs.version}";
-    hash = "sha256-lCtXILpZn1/laRnsfE5DlQQQKKvfHxOJu87SkpWKeTE=";
+    hash = "sha256-BiXWn6C8nrZr5fxZJSjt2GUoPZ7mVg2GGXz+6SJ1hm8=";
   };
 
   buildInputs = [ ncurses ];
