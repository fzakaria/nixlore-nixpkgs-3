From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] power-calibrate: 0.01.37 -> 0.01.38
Date: Sat, 02 Jan 2027 00:54:04 +0000
Message-ID: <610381.patch.4a4b17196b6c@nixpkgs.nixlore.dev>
In-Reply-To: <610381@nixpkgs.nixlore.dev>
References: <610381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610381/commits/4a4b17196b6c739440dbdf78eb331361e1ee570f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/power-calibrate/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/power-calibrate/package.nix b/pkgs/by-name/po/power-calibrate/package.nix
index 096fd54ab618..0f8dcb484e4a 100644
--- a/pkgs/by-name/po/power-calibrate/package.nix
+++ b/pkgs/by-name/po/power-calibrate/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "power-calibrate";
-  version = "0.01.37";
+  version = "0.01.38";
 
   src = fetchFromGitHub {
     owner = "ColinIanKing";
     repo = "power-calibrate";
     rev = "V${finalAttrs.version}";
-    hash = "sha256-DZ6rXbhaSNy3TEX+lwv3tyKQ7BXOZ9ycrff/7pF60j0=";
+    hash = "sha256-yULT75Daz6uXj7yJtvIoPBRhSHtAbFRmC2Xmw6Q9Zos=";
   };
 
   installFlags = [
