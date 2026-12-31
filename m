From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastjet: 3.5.3 -> 3.6.0
Date: Thu, 31 Dec 2026 14:29:05 +0000
Message-ID: <609844.patch.269b08837ce4@nixpkgs.nixlore.dev>
In-Reply-To: <609844@nixpkgs.nixlore.dev>
References: <609844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609844/commits/269b08837ce458fecd3316a299c7f157ee14dbd4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastjet/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/fastjet/package.nix b/pkgs/by-name/fa/fastjet/package.nix
index 329f0bcfe132..c82974ce6159 100644
--- a/pkgs/by-name/fa/fastjet/package.nix
+++ b/pkgs/by-name/fa/fastjet/package.nix
@@ -8,14 +8,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fastjet";
-  version = "3.5.3";
+  version = "3.6.0";
 
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchurl {
     url = "https://fastjet.fr/repo/fastjet-${finalAttrs.version}.tar.gz";
-    hash = "sha256-J5zOOOa6AYEbLxkT5YLlDDhFrPaOl/kkE+1FrEu43pw=";
+    hash = "sha256-jbwAJzQl+TZORkez/Ab6140q9+FlZidmVxGn+hfDzJc=";
   };
 
   postPatch = ''
