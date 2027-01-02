From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dolibarr: 24.0.4 -> 24.0.5
Date: Sat, 02 Jan 2027 06:59:45 +0000
Message-ID: <610459.patch.a7939a74a18b@nixpkgs.nixlore.dev>
In-Reply-To: <610459@nixpkgs.nixlore.dev>
References: <610459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610459/commits/a7939a74a18b416058d5cccc9c1bcc73facd4737
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102065945.2BKXZm0z6A2JyUQ-bHt3O7QNvTNOt_NixxlhTVD-TBo@z>

Diff: https://github.com/Dolibarr/dolibarr/compare/24.0.4...24.0.5

Changelog: https://github.com/Dolibarr/dolibarr/releases/tag/24.0.5
---
 pkgs/by-name/do/dolibarr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/dolibarr/package.nix b/pkgs/by-name/do/dolibarr/package.nix
index b3e4a22ecd1a..6e3e5a3a245b 100644
--- a/pkgs/by-name/do/dolibarr/package.nix
+++ b/pkgs/by-name/do/dolibarr/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dolibarr";
-  version = "24.0.4";
+  version = "24.0.5";
 
   src = fetchFromGitHub {
     owner = "Dolibarr";
     repo = "dolibarr";
     tag = finalAttrs.version;
-    hash = "sha256-tFHRiW6usKrR+8HhnX6pX/ooXlqI4mDQ5Y9cGO0myV0=";
+    hash = "sha256-s19eEAM+uWNg1Up811RTp7+9QnQeeaXBl3B6n7qczGo=";
   };
 
   dontBuild = true;
