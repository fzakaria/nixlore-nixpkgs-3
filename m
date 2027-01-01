From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] ifstate: 2.5.4 -> 2.5.5
Date: Fri, 01 Jan 2027 23:55:41 +0000
Message-ID: <610364.patch.61bc14baa62e@nixpkgs.nixlore.dev>
In-Reply-To: <610364@nixpkgs.nixlore.dev>
References: <610364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610364/commits/61bc14baa62ee1c9fcc6d7327600e1f07c660f26
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/if/ifstate/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/if/ifstate/package.nix b/pkgs/by-name/if/ifstate/package.nix
index 85ffb37520c4..f7f8b647dd04 100644
--- a/pkgs/by-name/if/ifstate/package.nix
+++ b/pkgs/by-name/if/ifstate/package.nix
@@ -17,12 +17,12 @@
 }:
 
 let
-  version = "2.5.4";
+  version = "2.5.5";
   src = fetchFromCodeberg {
     owner = "routerkit";
     repo = "ifstate";
     tag = version;
-    hash = "sha256-vE/Ic3KwjnMzvnweyXwPcU4tHQ6BuXjQkAwFzZCyTKs=";
+    hash = "sha256-h3jc/rcXX1/TpQIuZk0DuSW9p0QR1C2bOeF6KjtVU+Q=";
   };
   mainProgram = "ifstatecli";
 
