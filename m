From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openapv: 1.1.3.0 -> 1.1.4.0
Date: Wed, 30 Dec 2026 04:21:58 +0000
Message-ID: <609271.patch.f47a7975cb64@nixpkgs.nixlore.dev>
In-Reply-To: <609271@nixpkgs.nixlore.dev>
References: <609271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609271/commits/f47a7975cb64700343a22889512cf6424c0a672f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openapv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openapv/package.nix b/pkgs/by-name/op/openapv/package.nix
index 19d5ab1b45c7..21202af6938c 100644
--- a/pkgs/by-name/op/openapv/package.nix
+++ b/pkgs/by-name/op/openapv/package.nix
@@ -13,13 +13,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "openapv";
-  version = "1.1.3.0";
+  version = "1.1.4.0";
 
   src = fetchFromGitHub {
     owner = "AcademySoftwareFoundation";
     repo = "openapv";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tdzycn6iEowtTQvqgIJnlFWfd7pxwibB4we76UEgh3M=";
+    hash = "sha256-pSxNidtthQ9SmFdQBGTu8YwIM6k1cHdu6uDBGwCj0vQ=";
   };
 
   postPatch = ''
