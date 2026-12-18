From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] arc-theme: use 0 unstable prefix instead of date
Date: Fri, 18 Dec 2026 23:03:17 +0000
Message-ID: <604439.patch.1db9f3577332@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/1db9f357733206df546e656098202ff56e52888d
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arc-theme/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/arc-theme/package.nix b/pkgs/by-name/ar/arc-theme/package.nix
index b8382bcee0e2..ae78c6b1fbea 100644
--- a/pkgs/by-name/ar/arc-theme/package.nix
+++ b/pkgs/by-name/ar/arc-theme/package.nix
@@ -17,7 +17,7 @@
 
 stdenv.mkDerivation {
   pname = "arc-theme";
-  version = "20221218-unstable-2025-10-18";
+  version = "0-unstable-2025-10-18";
 
   src = fetchFromGitHub {
     owner = "jnsh";
