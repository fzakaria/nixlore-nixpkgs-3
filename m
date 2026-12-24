From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] witr: 0.4.0 -> 0.5.0
Date: Thu, 24 Dec 2026 18:47:38 +0000
Message-ID: <606995.patch.383ca9d24995@nixpkgs.nixlore.dev>
In-Reply-To: <606995@nixpkgs.nixlore.dev>
References: <606995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606995/commits/383ca9d24995b43d1f5de9e1bd72d4725568a0d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/witr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wi/witr/package.nix b/pkgs/by-name/wi/witr/package.nix
index cb7881a05013..cf22fdbdd2e1 100644
--- a/pkgs/by-name/wi/witr/package.nix
+++ b/pkgs/by-name/wi/witr/package.nix
@@ -6,13 +6,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "witr";
-  version = "0.4.0";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "pranshuparmar";
     repo = "witr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QWavAUfjVAQnD7ld5piS9iNd+J5r9lFLcsKdBc7bysc=";
+    hash = "sha256-x+yUkheQ56zFgw7UllvV0vyXpsKcrJy533CMfj2rLaI=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
