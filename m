From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fence: 0.1.67 -> 0.1.70
Date: Fri, 11 Dec 2026 16:27:32 +0000
Message-ID: <600895.patch.4bc5a8b6461c@nixpkgs.nixlore.dev>
In-Reply-To: <600895@nixpkgs.nixlore.dev>
References: <600895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600895/commits/4bc5a8b6461cfd1a29a5ad315699f8fd447498f3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/fence/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fe/fence/package.nix b/pkgs/by-name/fe/fence/package.nix
index f4384068cc65..d36cb1f61173 100644
--- a/pkgs/by-name/fe/fence/package.nix
+++ b/pkgs/by-name/fe/fence/package.nix
@@ -14,16 +14,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "fence";
-  version = "0.1.67";
+  version = "0.1.70";
 
   src = fetchFromGitHub {
     owner = "fencesandbox";
     repo = "fence";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Vl9xKiDpm4CC1LcYiOeQKawgxM69BzILXflNnpMRhH8=";
+    hash = "sha256-RmfaeceUsmNMEqAFlzr5cuKqaOjBpG323ZoI1SpTEwc=";
   };
 
-  vendorHash = "sha256-Dn6nc2i/tmm6Zrqge1r1ezi+WY/I8GU9m7x1cBKeY80=";
+  vendorHash = "sha256-b2706BO/xALZM2eQyRQX6vhNJ1kiaCJQiU3Y7r08FWU=";
 
   __structuredAttrs = true;
 
