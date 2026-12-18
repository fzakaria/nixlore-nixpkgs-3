From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libzen: 0.4.41 -> 0.4.42
Date: Fri, 18 Dec 2026 03:36:04 +0000
Message-ID: <604047.patch.97d340fa60cf@nixpkgs.nixlore.dev>
In-Reply-To: <604047@nixpkgs.nixlore.dev>
References: <604047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604047/commits/97d340fa60cfc270d29286f5a6fbdef334cd3ed1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libzen/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libzen/package.nix b/pkgs/by-name/li/libzen/package.nix
index 2aeb42fef49f..69065024fe8b 100644
--- a/pkgs/by-name/li/libzen/package.nix
+++ b/pkgs/by-name/li/libzen/package.nix
@@ -6,11 +6,11 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "0.4.41";
+  version = "0.4.42";
   pname = "libzen";
   src = fetchurl {
     url = "https://mediaarea.net/download/source/libzen/${finalAttrs.version}/libzen_${finalAttrs.version}.tar.bz2";
-    sha256 = "sha256-6yN9fT3Kbca6BocZQgon3gk0p4PMrrKGdWKzWvOQHi0=";
+    sha256 = "sha256-yv9HlVmO6EAEkJ/7tM+IcMnQhYzo2UQAkXRHroZUQtE=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
