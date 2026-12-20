From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fx-sh: 0.0.20 -> 0.0.21
Date: Sun, 20 Dec 2026 23:16:51 +0000
Message-ID: <605258.patch.02c0f86da74b@nixpkgs.nixlore.dev>
In-Reply-To: <605258@nixpkgs.nixlore.dev>
References: <605258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605258/commits/02c0f86da74b05208271ca0bac939153872fb58f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fx/fx-sh/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fx/fx-sh/package.nix b/pkgs/by-name/fx/fx-sh/package.nix
index e23edf2b2ab5..4eba226ceb3b 100644
--- a/pkgs/by-name/fx/fx-sh/package.nix
+++ b/pkgs/by-name/fx/fx-sh/package.nix
@@ -11,13 +11,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "fx-sh";
-  version = "0.0.20";
+  version = "0.0.21";
 
   src = fetchFromGitHub {
     owner = "vercel-labs";
     repo = "fx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zZLMPM8X0vvn7I+EpsQ0wkH0IvB0QYGuAXsxk1qyAWs=";
+    hash = "sha256-taTdhXTUJkCG9xg3UE/yMI6e020S8SDTrzRYekzq/VE=";
   };
 
   strictDeps = true;
