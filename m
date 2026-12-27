From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] arc-theme: use 0 unstable prefix instead of date
Date: Sun, 27 Dec 2026 00:34:11 +0000
Message-ID: <607829.patch.e9367be3a130@nixpkgs.nixlore.dev>
In-Reply-To: <607829@nixpkgs.nixlore.dev>
References: <607829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607829/commits/e9367be3a1301501bbd99ee453604ec7bd6e0c46
X-GitHub-Login: Sigmanificient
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
