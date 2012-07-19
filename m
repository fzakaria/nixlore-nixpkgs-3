From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] netrw: Add missing license to meta attributes.
Date: Thu, 19 Jul 2012 23:54:51 +0000
Message-ID: <56.patch.172f29cc3cd3@nixpkgs.nixlore.dev>
In-Reply-To: <56@nixpkgs.nixlore.dev>
References: <56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56/commits/172f29cc3cd39f4a3ef5bad0d7cb072b08573c02
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/netrw/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/networking/netrw/default.nix b/pkgs/tools/networking/netrw/default.nix
index eb03377fc52f..23ff6ddba55a 100644
--- a/pkgs/tools/networking/netrw/default.nix
+++ b/pkgs/tools/networking/netrw/default.nix
@@ -28,6 +28,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "A simple tool for transporting data over the network.";
+    license = stdenv.lib.licenses.gpl2;
     homepage = "http://mamuti.net/netrw/index.en.html";
   };
 }
