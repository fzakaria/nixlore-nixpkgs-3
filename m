From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sioyek: 2.0.0-unstable-2026-11-04 -> 2.0.0-unstable-2026-12-10
Date: Fri, 04 Dec 2026 17:58:17 +0000
Message-ID: <597592.patch.b3d0e7fbccfc@nixpkgs.nixlore.dev>
In-Reply-To: <597592@nixpkgs.nixlore.dev>
References: <597592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597592/commits/b3d0e7fbccfc2f5b0234d4a8691c57f6dda9e037
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sioyek/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/sioyek/package.nix b/pkgs/by-name/si/sioyek/package.nix
index 434849ecfe83..6cedd25b2f68 100644
--- a/pkgs/by-name/si/sioyek/package.nix
+++ b/pkgs/by-name/si/sioyek/package.nix
@@ -16,13 +16,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "sioyek";
-  version = "2.0.0-unstable-2026-11-04";
+  version = "2.0.0-unstable-2026-12-10";
 
   src = fetchFromGitHub {
     owner = "ahrm";
     repo = "sioyek";
-    rev = "1e2f8037353724a83ccb10a697e28e295383e017";
-    hash = "sha256-wfV4Mwpj1WE00UMTE+8OzVTf3IwF5+ReM4NlBbsy5Ec=";
+    rev = "9b0ebb23b14ff46bd2d50a280eec27c4b67afe88";
+    hash = "sha256-U7oLZ+a/P+G36gDm1XK1gK6auzMC8hlZgjJPOR5WoHU=";
   };
 
   buildInputs = [
