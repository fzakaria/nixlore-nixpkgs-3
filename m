From: "David Izquierdo" <david@izquierdofernandez.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] steam-runtime-wrapped: add libtbb
Date: Sat, 21 Oct 2017 14:34:00 +0000
Message-ID: <30653.patch.9c7585fe4468@nixpkgs.nixlore.dev>
In-Reply-To: <30653@nixpkgs.nixlore.dev>
References: <30653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30653/commits/9c7585fe4468a88f4c709e80bbac4d15de8a1c11
X-GitHub-Login: DIzFer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/steam/runtime-wrapped.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/steam/runtime-wrapped.nix b/pkgs/games/steam/runtime-wrapped.nix
index 1ec9fc7d5d97..4c3faa074187 100644
--- a/pkgs/games/steam/runtime-wrapped.nix
+++ b/pkgs/games/steam/runtime-wrapped.nix
@@ -57,6 +57,7 @@ let
     glew110
     openssl
     libidn
+    libtbb
 
     # Other things from runtime
     xlibs.libXinerama
