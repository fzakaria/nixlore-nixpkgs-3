From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oh-my-rime: 0-unstable-2026-12-13 -> 0-unstable-2026-12-22
Date: Thu, 24 Dec 2026 13:07:00 +0000
Message-ID: <606910.patch.c7c94b998072@nixpkgs.nixlore.dev>
In-Reply-To: <606910@nixpkgs.nixlore.dev>
References: <606910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606910/commits/c7c94b998072d97e6386c9a3365ac4f8b810ba0f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oh/oh-my-rime/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oh/oh-my-rime/package.nix b/pkgs/by-name/oh/oh-my-rime/package.nix
index 24d7f04234dc..f08b89853978 100644
--- a/pkgs/by-name/oh/oh-my-rime/package.nix
+++ b/pkgs/by-name/oh/oh-my-rime/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenvNoCC.mkDerivation {
   pname = "oh-my-rime";
-  version = "0-unstable-2026-12-13";
+  version = "0-unstable-2026-12-22";
 
   src = fetchFromGitHub {
     owner = "Mintimate";
     repo = "oh-my-rime";
-    rev = "20ec4fd92763810ded748cc2a0d1af6bb4b77c2a";
-    hash = "sha256-+eDPlzHTrg0V788TRst7ySscQ3klMiM6g6fyWE9filE=";
+    rev = "fe3ec663d9f97b5bb8dc051753c951e31f0b545f";
+    hash = "sha256-C/mDs2AoboOUvDJNgsRJt1yClAKb6autssg6Ov4hkmM=";
   };
 
   installPhase = # bash
