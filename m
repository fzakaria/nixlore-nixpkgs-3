From: "Eduard Carreras" <ecarreras@gisce.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Remove pwd to know where I am
Date: Mon, 15 Oct 2012 18:04:08 +0000
Message-ID: <154.patch.996205562713@nixpkgs.nixlore.dev>
In-Reply-To: <154@nixpkgs.nixlore.dev>
References: <154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154/commits/99620556271332fc0e9c1c877de1f2a698920ad9
X-GitHub-Login: ecarreras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/synergy/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/misc/synergy/default.nix b/pkgs/applications/misc/synergy/default.nix
index 528b5763429d..a267a29c7e2e 100644
--- a/pkgs/applications/misc/synergy/default.nix
+++ b/pkgs/applications/misc/synergy/default.nix
@@ -16,7 +16,6 @@ stdenv.mkDerivation rec {
   
   installPhase = ''
     ensureDir $out/bin
-    pwd
     cp ../bin/synergyc $out/bin
     cp ../bin/synergys $out/bin
     cp ../bin/synergyd $out/bin
