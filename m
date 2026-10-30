From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tiny-dfr: 0.3.7 -> 0.3.9
Date: Fri, 30 Oct 2026 13:36:52 +0000
Message-ID: <580985.patch.ceab89aeb466@nixpkgs.nixlore.dev>
In-Reply-To: <580985@nixpkgs.nixlore.dev>
References: <580985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580985/commits/ceab89aeb466940c8cb7ba79c0be472ee0fef7e5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tiny-dfr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ti/tiny-dfr/package.nix b/pkgs/by-name/ti/tiny-dfr/package.nix
index 539d5d9a2502..4c69163fe156 100644
--- a/pkgs/by-name/ti/tiny-dfr/package.nix
+++ b/pkgs/by-name/ti/tiny-dfr/package.nix
@@ -17,16 +17,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tiny-dfr";
-  version = "0.3.7";
+  version = "0.3.9";
 
   src = fetchFromGitHub {
     owner = "AsahiLinux";
     repo = "tiny-dfr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NwZ/uhVyI3NeI5CUsM42HUu6SpG0Lh8Mj66RY+ZuqBM=";
+    hash = "sha256-GK5G+y3TCk15eRjKk98uj5kDYXoeExAxdJ50Zm7+aOI=";
   };
 
-  cargoHash = "sha256-k9mXEKn+LqFJraLm2ahGGAbVUNeNPnEwt1wGEOXeSrc=";
+  cargoHash = "sha256-zZy8skchOg1oLZsmCJGpyw0ZixKcpjG/u18ooUYDl8U=";
 
   nativeBuildInputs = [
     pkg-config
