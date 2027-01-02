From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] powerstat: 0.04.06 -> 0.04.07
Date: Sat, 02 Jan 2027 01:03:44 +0000
Message-ID: <610387.patch.17554ca8dc27@nixpkgs.nixlore.dev>
In-Reply-To: <610387@nixpkgs.nixlore.dev>
References: <610387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610387/commits/17554ca8dc27eae70d4bc5ce8b2708e0d1d4571c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/powerstat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/powerstat/package.nix b/pkgs/by-name/po/powerstat/package.nix
index ee3df9296f76..68291703c2d6 100644
--- a/pkgs/by-name/po/powerstat/package.nix
+++ b/pkgs/by-name/po/powerstat/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "powerstat";
-  version = "0.04.06";
+  version = "0.04.07";
 
   src = fetchFromGitHub {
     owner = "ColinIanKing";
     repo = "powerstat";
     rev = "V${finalAttrs.version}";
-    hash = "sha256-naCaCwteDYwIGqvffRGc5AoYMOXHP2OlKMx4zaEztmE=";
+    hash = "sha256-y2XaSbVcb2eWlp9uF0enA6CqNo3vbC91BJLWd6t3xgE=";
   };
 
   installFlags = [
