From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gyre-fonts: add kamadorueda to maintainers
Date: Wed, 23 Dec 2026 19:13:36 +0000
Message-ID: <606582.patch.6b75de487b8e@nixpkgs.nixlore.dev>
In-Reply-To: <606582@nixpkgs.nixlore.dev>
References: <606582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606582/commits/6b75de487b8ee6fce2b9e8f040972d783d3b5174
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/gy/gyre-fonts/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gy/gyre-fonts/package.nix b/pkgs/by-name/gy/gyre-fonts/package.nix
index 7458b0c07486..7e0710ae9566 100644
--- a/pkgs/by-name/gy/gyre-fonts/package.nix
+++ b/pkgs/by-name/gy/gyre-fonts/package.nix
@@ -35,6 +35,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://www.gust.org.pl/projects/e-foundry/tex-gyre/index_html#Readings";
     license = lib.licenses.lppl13c;
     platforms = lib.platforms.all;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.kamadorueda ];
   };
 })
