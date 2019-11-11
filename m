From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos-shell: corret meta
Date: Mon, 11 Nov 2019 01:19:57 +0000
Message-ID: <73192.patch.7bb1f9b935e8@nixpkgs.nixlore.dev>
In-Reply-To: <73192@nixpkgs.nixlore.dev>
References: <73192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73192/commits/7bb1f9b935e8c2d00561195ad7ecadcefbec254e
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Renaud <c0bw3b@users.noreply.github.com>
---
 pkgs/tools/package-management/nixos-shell/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nixos-shell/default.nix b/pkgs/tools/package-management/nixos-shell/default.nix
index b3dc60f2b5fa..fa199227c418 100644
--- a/pkgs/tools/package-management/nixos-shell/default.nix
+++ b/pkgs/tools/package-management/nixos-shell/default.nix
@@ -22,6 +22,6 @@ stdenv.mkDerivation rec{
     homepage = "https://github.com/wavewave/nixos-shell" ;
     description = "Spawn ephemeral development environments in containers";
     license = licenses.free;
-    platform = platforms.linux;
+    platforms = platforms.linux;
   };
 }
