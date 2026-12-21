From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] mtr: 0.96 -> 0.97
Date: Mon, 21 Dec 2026 21:34:11 +0000
Message-ID: <605724.patch.cc8676f4bb7c@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/cc8676f4bb7cd065ae5596c19299e74922db6102
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/traviscross/mtr/compare/v0.96...v0.97
---
 pkgs/by-name/mt/mtr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mt/mtr/package.nix b/pkgs/by-name/mt/mtr/package.nix
index da646238a720..6e09ea2082a0 100644
--- a/pkgs/by-name/mt/mtr/package.nix
+++ b/pkgs/by-name/mt/mtr/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation rec {
   pname = "mtr${lib.optionalString withGtk "-gui"}";
-  version = "0.96";
+  version = "0.97";
 
   src = fetchFromGitHub {
     owner = "traviscross";
     repo = "mtr";
     rev = "v${version}";
-    sha256 = "sha256-Oit0jEm1g+jYCIoTak/mcdlF14GDkDOAWKmX2mYw30M=";
+    sha256 = "sha256-WTrghvHOaysXzJxqllhq/G9+rIsVIXznwtP0UodXQiw=";
   };
 
   # we need this before autoreconfHook does its thing
