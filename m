From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chameleon-cli: 2.3.0-unstable-2026-11-11 -> 2.3.0-unstable-2026-12-20
Date: Tue, 22 Dec 2026 23:18:15 +0000
Message-ID: <606198.patch.bd87aa3d5fc8@nixpkgs.nixlore.dev>
In-Reply-To: <606198@nixpkgs.nixlore.dev>
References: <606198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606198/commits/bd87aa3d5fc8ff8c26b0b394c9a0355041edc791
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chameleon-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chameleon-cli/package.nix b/pkgs/by-name/ch/chameleon-cli/package.nix
index e78887d30743..e1274924aa5a 100644
--- a/pkgs/by-name/ch/chameleon-cli/package.nix
+++ b/pkgs/by-name/ch/chameleon-cli/package.nix
@@ -23,14 +23,14 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "chameleon-cli";
-  version = "2.3.0-unstable-2026-11-11";
+  version = "2.3.0-unstable-2026-12-20";
 
   src = fetchFromGitHub {
     owner = "RfidResearchGroup";
     repo = "ChameleonUltra";
-    rev = "6009a5fb8adbb92d3efb548eaac9e501bd179801";
+    rev = "d2757aeb3952c5c15f93e90565e8a8d434d4b46a";
     rootDir = "software";
-    hash = "sha256-HWBSKKpdl3GcGkU2BjBAwoonJ42V9XDXtS7knEL3f0U=";
+    hash = "sha256-1+nkR6APjK9kYJpg5lRcFeGmFj+QdSrY3E78RWO2dX8=";
   };
 
   postPatch = ''
