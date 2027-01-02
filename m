From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] go-judge: 1.14.2 -> 1.15.1
Date: Sat, 02 Jan 2027 14:11:42 +0000
Message-ID: <610635.patch.9cd18733c2d0@nixpkgs.nixlore.dev>
In-Reply-To: <610635@nixpkgs.nixlore.dev>
References: <610635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610635/commits/9cd18733c2d0e2ef79c0793e5343c7e413e723a2
X-GitHub-Login: imcvampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-judge/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go-judge/package.nix b/pkgs/by-name/go/go-judge/package.nix
index 631670ff5fd0..9ba904207aa1 100644
--- a/pkgs/by-name/go/go-judge/package.nix
+++ b/pkgs/by-name/go/go-judge/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "go-judge";
-  version = "1.14.2";
+  version = "1.15.1";
 
   src = fetchFromGitHub {
     owner = "criyle";
     repo = "go-judge";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-69qYe7nhSWI9x2hScjuW7Meu6jsDoPF9pqM3I9CQq9Y=";
+    hash = "sha256-Jr3dmn9Cjm2sT8Y4IjKSq2B4Lz5OXTtZkh4cV18TGJ8=";
   };
 
-  vendorHash = "sha256-/bJ6oEhsFWJmQublC+Bwy5267Rvhi6A/jW+2sTJTrFc=";
+  vendorHash = "sha256-WemtEEFF3xJ4GXvDsy7xdV523UeHM4xl300K5azJl/Q=";
 
   tags = [
     "nomsgpack"
