From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vitejs: 8.4.2 -> 8.4.5
Date: Thu, 24 Dec 2026 02:43:02 +0000
Message-ID: <606752.patch.6bd99455afe1@nixpkgs.nixlore.dev>
In-Reply-To: <606752@nixpkgs.nixlore.dev>
References: <606752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606752/commits/6bd99455afe1f170da8b4a979c192385ba270a44
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vitejs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vi/vitejs/package.nix b/pkgs/by-name/vi/vitejs/package.nix
index 61149e23c320..1de0eebe7b71 100644
--- a/pkgs/by-name/vi/vitejs/package.nix
+++ b/pkgs/by-name/vi/vitejs/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vitejs";
-  version = "8.4.2";
+  version = "8.4.5";
 
   src = fetchFromGitHub {
     owner = "vitejs";
     repo = "vite";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-y0BByEueKLOTxqlSB390ro7tXJNpoWGQKS+br6VEY9w=";
+    hash = "sha256-9zV6BWhiO6Bhdl+Kj8tt9OMBjQw6dgc1uSP9r02fkJ8=";
   };
 
   nativeBuildInputs = [
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     pnpm = pnpm_12;
     fetcherVersion = 5;
-    hash = "sha256-3tM5yIqe6vkyxL8Gj+xceGg8R0N1guBwS8gd1ZJqGpA=";
+    hash = "sha256-ds55dreZDZRPCz1dTdasSoa/Al6TzyqJlDTjeP9vaY8=";
   };
 
   buildPhase = ''
