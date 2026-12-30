From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] museum: 1.3.72 -> 1.3.73
Date: Wed, 30 Dec 2026 07:49:34 +0000
Message-ID: <609327.patch.661d1797543a@nixpkgs.nixlore.dev>
In-Reply-To: <609327@nixpkgs.nixlore.dev>
References: <609327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609327/commits/661d1797543a375593522b422b6d82adec745abf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/museum/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mu/museum/package.nix b/pkgs/by-name/mu/museum/package.nix
index de3964c5dc9b..3a913bb3e0fd 100644
--- a/pkgs/by-name/mu/museum/package.nix
+++ b/pkgs/by-name/mu/museum/package.nix
@@ -10,17 +10,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "museum";
-  version = "1.3.72";
+  version = "1.3.73";
 
   src = fetchFromGitHub {
     owner = "ente";
     repo = "ente";
     sparseCheckout = [ "server" ];
     tag = "photos-v${finalAttrs.version}";
-    hash = "sha256-8rohjysWILXjZkaQDa136Y1qyPBGoJU2wJMxyJDrq7o=";
+    hash = "sha256-LvXmrDOmgOWOTzXtL5fjoarEe+kn3vJDAzDbwXF10Mk=";
   };
 
-  vendorHash = "sha256-FxQ+3q5YKObY1ttz1hsKTZD9Lm3VU1YZHlrvyLQV5C4=";
+  vendorHash = "sha256-NjM5gt0KuNQ+sUas/CJFeIaLwVAroOjvuglA969hIc8=";
 
   sourceRoot = "${finalAttrs.src.name}/server";
 
