From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oh-my-zsh: 2026-12-04 -> 2026-12-16
Date: Wed, 16 Dec 2026 09:38:17 +0000
Message-ID: <603124.patch.ffd7002ad0d8@nixpkgs.nixlore.dev>
In-Reply-To: <603124@nixpkgs.nixlore.dev>
References: <603124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603124/commits/ffd7002ad0d8759773bc6fa653b9b904cf4272a8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216093817.9VC3L3zTRWfPk7a7kashbJQbXAXx4lAO3_I2dKlS1vg@z>

---
 pkgs/by-name/oh/oh-my-zsh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oh/oh-my-zsh/package.nix b/pkgs/by-name/oh/oh-my-zsh/package.nix
index 266e06e09152..5299c571d3de 100644
--- a/pkgs/by-name/oh/oh-my-zsh/package.nix
+++ b/pkgs/by-name/oh/oh-my-zsh/package.nix
@@ -19,14 +19,14 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "2026-12-04";
+  version = "2026-12-16";
   pname = "oh-my-zsh";
 
   src = fetchFromGitHub {
     owner = "ohmyzsh";
     repo = "ohmyzsh";
-    rev = "2dee1cb94f5221de0bc13f4f3fa3680d58207f9e";
-    sha256 = "sha256-y5I3Ejb2hB9rrMzGzZWi2krAEY4DsTMCaO24YZwYfpY=";
+    rev = "ca2a9391ab361965a19a4084257cdf9ed0324e8f";
+    sha256 = "sha256-F4FRDXo3FuCX8ghbu0FoAvOXgJRQMUnzhv4zNso9U/c=";
   };
 
   strictDeps = true;
