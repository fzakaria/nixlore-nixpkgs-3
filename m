From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] panache: 3.20.1 -> 3.21.1
Date: Thu, 24 Dec 2026 15:04:39 +0000
Message-ID: <606947.patch.e22c65ab0b86@nixpkgs.nixlore.dev>
In-Reply-To: <606947@nixpkgs.nixlore.dev>
References: <606947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606947/commits/e22c65ab0b8657e325781f911134a5ad4c2882bb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/panache/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/panache/package.nix b/pkgs/by-name/pa/panache/package.nix
index 80dee9b0416b..fba20b960fb4 100644
--- a/pkgs/by-name/pa/panache/package.nix
+++ b/pkgs/by-name/pa/panache/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "panache";
-  version = "3.20.1";
+  version = "3.21.1";
 
   src = fetchFromGitHub {
     owner = "jolars";
     repo = "panache";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IzlkgyEUcGieSdVIlYezOWFL27yxA5kOjxWV9jj7nig=";
+    hash = "sha256-EcbIYK1OReBFTic1LoRwnDJiqywJLzJS6uzVfRYobc8=";
   };
 
-  cargoHash = "sha256-7DMzbyjnJgXjA6twBT4LxpBnq0pTZp8/vYoKkN3AE4M=";
+  cargoHash = "sha256-BWB71TgxmMBvT2wLBq+h74n87WRCh3ekytfTD8oF+jc=";
 
   nativeBuildInputs = [
     installShellFiles
