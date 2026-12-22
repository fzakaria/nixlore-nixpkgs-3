From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyperrogue: 13.1p -> 13.1q
Date: Tue, 22 Dec 2026 15:16:44 +0000
Message-ID: <606004.patch.724ebe01d8ca@nixpkgs.nixlore.dev>
In-Reply-To: <606004@nixpkgs.nixlore.dev>
References: <606004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606004/commits/724ebe01d8ca880355f423b69c3ed0bce8d9b981
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyperrogue/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hyperrogue/package.nix b/pkgs/by-name/hy/hyperrogue/package.nix
index f65261bf06f2..edd84d0ba494 100644
--- a/pkgs/by-name/hy/hyperrogue/package.nix
+++ b/pkgs/by-name/hy/hyperrogue/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hyperrogue";
-  version = "13.1p";
+  version = "13.1q";
 
   src = fetchFromGitHub {
     owner = "zenorogue";
     repo = "hyperrogue";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-Wfyak/mSgaN71H8WOy6r8DvVP7JJhRaXGfPejzGWl+U=";
+    sha256 = "sha256-tTYgo9R0psasfW8LH5wJ1hZUFsSSWR2+s+/4npNDJzI=";
   };
 
   env = {
