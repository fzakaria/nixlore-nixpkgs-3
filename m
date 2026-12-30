From: "Filip Jani" <54062667+fifal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] craft-i18n: 0-unstable-2026-12-09 -> 0-unstable-2026-12-27
Date: Wed, 30 Dec 2026 11:03:54 +0000
Message-ID: <609389.patch.fcdee7f3974b@nixpkgs.nixlore.dev>
In-Reply-To: <609389@nixpkgs.nixlore.dev>
References: <609389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609389/commits/fcdee7f3974bd611f237f91a5d88364df400bd89
X-GitHub-Login: fifal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/craft-i18n/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cr/craft-i18n/package.nix b/pkgs/by-name/cr/craft-i18n/package.nix
index fc47cac0e962..d856e5ad6f96 100644
--- a/pkgs/by-name/cr/craft-i18n/package.nix
+++ b/pkgs/by-name/cr/craft-i18n/package.nix
@@ -6,7 +6,7 @@
 
 stdenvNoCC.mkDerivation {
   pname = "craft-i18n";
-  version = "0-unstable-2026-12-09";
+  version = "0-unstable-2026-12-27";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -14,8 +14,8 @@ stdenvNoCC.mkDerivation {
   src = fetchFromGitHub {
     owner = "storytold";
     repo = "craft-i18n";
-    rev = "02f5956811881daad9ea25c87501671b1e140a97";
-    hash = "sha256-MjNf1dHIN4O6XhiqqzZd+hZG64CJPTJn7jluCg1xYdE=";
+    rev = "78b1108ea135f9f2d265067af068628deefe76e1";
+    hash = "sha256-AHcDdzZ+PuWU6F8qdwlSwlQv8sSxvRKZcWb4EUkoyLI=";
   };
 
   installPhase = ''
