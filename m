From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vcluster: 0.38.0 -> 0.38.1
Date: Mon, 28 Dec 2026 08:27:25 +0000
Message-ID: <608387.patch.0d958fa8d98e@nixpkgs.nixlore.dev>
In-Reply-To: <608387@nixpkgs.nixlore.dev>
References: <608387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608387/commits/0d958fa8d98ed6fc4ca4194397067fbf148dcbb8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228082725.Cppn7qKXSovcfekIHgIH5jyVCbi-7q6Rl5q8HGXggJY@z>

---
 pkgs/by-name/vc/vcluster/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vc/vcluster/package.nix b/pkgs/by-name/vc/vcluster/package.nix
index 3651678f3ba8..0b3bead53bf1 100644
--- a/pkgs/by-name/vc/vcluster/package.nix
+++ b/pkgs/by-name/vc/vcluster/package.nix
@@ -13,13 +13,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "vcluster";
-  version = "0.38.0";
+  version = "0.38.1";
 
   src = fetchFromGitHub {
     owner = "loft-sh";
     repo = "vcluster";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EyYPItwqY+91k8vFD6FO7WC7gU6NHC7VvkoIWOJDLA8=";
+    hash = "sha256-6vM7oTl/6JpH6AqIoSsYfR4n4GGxSWXbXiy9qhG5KSI=";
   };
 
   vendorHash = null;
