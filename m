From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sioyek: 2.0.0-unstable-2026-11-04 -> 2.0.0-unstable-2026-12-21
Date: Fri, 04 Dec 2026 17:58:17 +0000
Message-ID: <597592.patch.132011109905@nixpkgs.nixlore.dev>
In-Reply-To: <597592@nixpkgs.nixlore.dev>
References: <597592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597592/commits/132011109905ae37bd309e87dfe2ca0b1d224a54
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sioyek/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/sioyek/package.nix b/pkgs/by-name/si/sioyek/package.nix
index 434849ecfe83..a4385df2cf17 100644
--- a/pkgs/by-name/si/sioyek/package.nix
+++ b/pkgs/by-name/si/sioyek/package.nix
@@ -16,13 +16,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "sioyek";
-  version = "2.0.0-unstable-2026-11-04";
+  version = "2.0.0-unstable-2026-12-21";
 
   src = fetchFromGitHub {
     owner = "ahrm";
     repo = "sioyek";
-    rev = "1e2f8037353724a83ccb10a697e28e295383e017";
-    hash = "sha256-wfV4Mwpj1WE00UMTE+8OzVTf3IwF5+ReM4NlBbsy5Ec=";
+    rev = "2f4645da091c99f3decc7563e4fea6c495ea5aeb";
+    hash = "sha256-99IWB4IZ46rs8TJm5DmLP1QWKGCbFAOHAEzD2BS/ZC0=";
   };
 
   buildInputs = [
