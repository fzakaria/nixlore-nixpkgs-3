From: "Daniel McCarney" <daniel@binaryparadox.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rustls-ffi: drop unused apacheHttpd argument
Date: Sun, 20 Dec 2026 21:14:57 +0000
Message-ID: <605217.patch.fce139d1ed7c@nixpkgs.nixlore.dev>
In-Reply-To: <605217@nixpkgs.nixlore.dev>
References: <605217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605217/commits/fce139d1ed7ca0eab1f05fdf528d9612c35cf3e7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2d1462a1df4dc77edd1333949fa23b88c5a3f858)
---
 pkgs/by-name/ru/rustls-ffi/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ru/rustls-ffi/package.nix b/pkgs/by-name/ru/rustls-ffi/package.nix
index 5bf90b2d012f..d8f92c8c622f 100644
--- a/pkgs/by-name/ru/rustls-ffi/package.nix
+++ b/pkgs/by-name/ru/rustls-ffi/package.nix
@@ -10,7 +10,6 @@
   cacert,
   libiconv,
   curl,
-  apacheHttpd,
   testers,
 }:
 
