From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dolibarr: 24.0.4 -> 24.0.5
Date: Sat, 02 Jan 2027 08:42:36 +0000
Message-ID: <610489.patch.c44763459cfe@nixpkgs.nixlore.dev>
In-Reply-To: <610489@nixpkgs.nixlore.dev>
References: <610489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610489/commits/c44763459cfed4e27c74e1633d524a2219421f5d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Dolibarr/dolibarr/compare/24.0.4...24.0.5

Changelog: https://github.com/Dolibarr/dolibarr/releases/tag/24.0.5

(cherry picked from commit a7939a74a18b416058d5cccc9c1bcc73facd4737)

Assisted-by: OpenCode (mistral-5-flash)
---
 pkgs/by-name/do/dolibarr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/dolibarr/package.nix b/pkgs/by-name/do/dolibarr/package.nix
index cde82d958ce1..6e3e5a3a245b 100644
--- a/pkgs/by-name/do/dolibarr/package.nix
+++ b/pkgs/by-name/do/dolibarr/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dolibarr";
-  version = "24.0.3";
+  version = "24.0.5";
 
   src = fetchFromGitHub {
     owner = "Dolibarr";
     repo = "dolibarr";
     tag = finalAttrs.version;
-    hash = "sha256-Cw6Zh7GwXpc9iuVCl4x4OBPkhSh+6isgaasnCktp1JM=";
+    hash = "sha256-s19eEAM+uWNg1Up811RTp7+9QnQeeaXBl3B6n7qczGo=";
   };
 
   dontBuild = true;
