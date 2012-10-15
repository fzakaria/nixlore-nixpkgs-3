From: "Eduard Carreras" <ecarreras@gisce.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fix align
Date: Mon, 15 Oct 2012 18:04:07 +0000
Message-ID: <154.patch.1bf9b9bc7be3@nixpkgs.nixlore.dev>
In-Reply-To: <154@nixpkgs.nixlore.dev>
References: <154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154/commits/1bf9b9bc7be39752392a504a3cce6d600caab463
X-GitHub-Login: ecarreras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/synergy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/synergy/default.nix b/pkgs/applications/misc/synergy/default.nix
index 9708119ecf87..528b5763429d 100644
--- a/pkgs/applications/misc/synergy/default.nix
+++ b/pkgs/applications/misc/synergy/default.nix
@@ -18,8 +18,8 @@ stdenv.mkDerivation rec {
     ensureDir $out/bin
     pwd
     cp ../bin/synergyc $out/bin
-   	cp ../bin/synergys $out/bin
-   	cp ../bin/synergyd $out/bin
+    cp ../bin/synergys $out/bin
+    cp ../bin/synergyd $out/bin
   '';
 
   meta = { 
