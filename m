From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clojure: 1.12.8.1686 -> 1.12.8.1691
Date: Sun, 27 Dec 2026 14:33:33 +0000
Message-ID: <608076.patch.441420977cd0@nixpkgs.nixlore.dev>
In-Reply-To: <608076@nixpkgs.nixlore.dev>
References: <608076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608076/commits/441420977cd0cf4dafb9d1c5865038a9a87a1dae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clojure/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clojure/package.nix b/pkgs/by-name/cl/clojure/package.nix
index 77e58632aced..49be39cbb0e5 100644
--- a/pkgs/by-name/cl/clojure/package.nix
+++ b/pkgs/by-name/cl/clojure/package.nix
@@ -15,12 +15,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "clojure";
-  version = "1.12.8.1686";
+  version = "1.12.8.1691";
 
   src = fetchurl {
     # https://github.com/clojure/brew-install/releases
     url = "https://github.com/clojure/brew-install/releases/download/${finalAttrs.version}/clojure-tools-${finalAttrs.version}.tar.gz";
-    hash = "sha256-BhVHbJ5PNiEhaWU7cCOpqXAxM8MsmNOGsYe/sMj40Fk=";
+    hash = "sha256-c8piM1fBxV8YWbble9qUcNVFieQGqCy+o3jzsWBcYxY=";
   };
 
   nativeBuildInputs = [
