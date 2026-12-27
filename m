From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libite: 2.6.2 -> 2.7.0
Date: Sun, 27 Dec 2026 20:04:48 +0000
Message-ID: <608195.patch.e0f702e1ead4@nixpkgs.nixlore.dev>
In-Reply-To: <608195@nixpkgs.nixlore.dev>
References: <608195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608195/commits/e0f702e1ead47b894229a7c9b724dfc2e009144e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libite/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libite/package.nix b/pkgs/by-name/li/libite/package.nix
index f5b9d2a2d5a4..46fcfe6fb3e8 100644
--- a/pkgs/by-name/li/libite/package.nix
+++ b/pkgs/by-name/li/libite/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libite";
-  version = "2.6.2";
+  version = "2.7.0";
 
   src = fetchFromGitHub {
     owner = "troglobit";
     repo = "libite";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-hm3cd7UnskfwEvcMRGHei8KLt0k+WlCzB1LMnZdYo+g=";
+    sha256 = "sha256-8A5Yr6l1I+UQ14I9YFmsEvxYjWuCwLUYmRHNb36xs4g=";
   };
 
   nativeBuildInputs = [
