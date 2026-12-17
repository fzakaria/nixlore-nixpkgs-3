From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mozcdic-ut-personal-names: 0-unstable-2026-11-03 -> 0-unstable-2026-12-10
Date: Thu, 17 Dec 2026 15:15:47 +0000
Message-ID: <603811.patch.bea28bb38cbf@nixpkgs.nixlore.dev>
In-Reply-To: <603811@nixpkgs.nixlore.dev>
References: <603811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603811/commits/bea28bb38cbf751d6c9031fc1c96d481c08c0690
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mozcdic-ut-personal-names/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/mozcdic-ut-personal-names/package.nix b/pkgs/by-name/mo/mozcdic-ut-personal-names/package.nix
index de3edcbf0680..4869ba6ffda7 100644
--- a/pkgs/by-name/mo/mozcdic-ut-personal-names/package.nix
+++ b/pkgs/by-name/mo/mozcdic-ut-personal-names/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "mozcdic-ut-personal-names";
-  version = "0-unstable-2026-11-03";
+  version = "0-unstable-2026-12-10";
 
   src = fetchFromGitHub {
     owner = "utuhiro78";
     repo = "mozcdic-ut-personal-names";
-    rev = "3da38e0187c5db754c420a5733ae95640652323c";
-    hash = "sha256-EWzhuX/v/M25HSQbJrX2MwQ8rmJCu34kFPFkAZB+ZGk=";
+    rev = "c2e80bb45d14fb546dc46c8b414662c1eeb73bf5";
+    hash = "sha256-Y362gLbkqA1tPS/bE1ltYu5OlOTgcIW+ubDrTU6prnE=";
   };
 
   installPhase = ''
