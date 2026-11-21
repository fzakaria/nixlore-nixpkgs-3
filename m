From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xnviewmp: 1.12.2 -> 1.12.4
Date: Sat, 21 Nov 2026 09:26:10 +0000
Message-ID: <591217.patch.e8ee82ebb03b@nixpkgs.nixlore.dev>
In-Reply-To: <591217@nixpkgs.nixlore.dev>
References: <591217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591217/commits/e8ee82ebb03be33a82bb54770f6c01058a11dd5b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xn/xnviewmp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xn/xnviewmp/package.nix b/pkgs/by-name/xn/xnviewmp/package.nix
index a3c5acfd4da3..40afe4ca86ed 100644
--- a/pkgs/by-name/xn/xnviewmp/package.nix
+++ b/pkgs/by-name/xn/xnviewmp/package.nix
@@ -25,11 +25,11 @@ let
 in
 appimageTools.wrapType2 rec {
   pname = "xnviewmp";
-  version = "1.12.2";
+  version = "1.12.4";
 
   src = fetchurl {
     url = "https://download.xnview.com/old_versions/XnView_MP/XnView_MP-${version}.glibc2.34-x86_64.AppImage";
-    hash = "sha256-K7S5cdwATPdaiLzQBLgn2kzEmrYRTqAfizpQKg30qCE=";
+    hash = "sha256-+aoKb0QqOoQZhRZ2qyXyJFyvyPNB0aDG8eTLi2ZAPfc=";
   };
 
   nativeBuildInputs = [
