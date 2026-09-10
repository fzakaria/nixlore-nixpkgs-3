From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] djlint: 1.44.2 -> 1.54.9
Date: Thu, 10 Sep 2026 00:03:46 +0000
Message-ID: <561768.patch.f2c4180b16da@nixpkgs.nixlore.dev>
In-Reply-To: <561768@nixpkgs.nixlore.dev>
References: <561768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561768/commits/f2c4180b16da890ea2c150ec257a31eb9bf5c9a1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dj/djlint/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dj/djlint/package.nix b/pkgs/by-name/dj/djlint/package.nix
index 36d9d05a202e..a41e4d4c4433 100644
--- a/pkgs/by-name/dj/djlint/package.nix
+++ b/pkgs/by-name/dj/djlint/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "djlint";
-  version = "1.44.2";
+  version = "1.54.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "djlint";
     repo = "djlint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PnTGd5/O66Yq/nP8IYUpSKiBr3ImJaL8XVUv3E/JLY8=";
+    hash = "sha256-t8dPIuAYNiJTYWDj8x51edrU/1hWa79kClF3NcaJz6w=";
   };
 
   build-system = with python3.pkgs; [
