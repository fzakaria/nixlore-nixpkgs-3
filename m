From: "samuelskovbakke" <samuel@skovbakke.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fetch: 2.3.0 -> 3.0.0
Date: Tue, 22 Dec 2026 19:26:51 +0000
Message-ID: <606082.patch.568865b3d569@nixpkgs.nixlore.dev>
In-Reply-To: <606082@nixpkgs.nixlore.dev>
References: <606082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606082/commits/568865b3d569d8f46cd65036fdf398d6646404b8
X-GitHub-Login: samuelskovbakke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222192651.1nVSadgMGOpkJCd-vOyCigjouxNFrEkUXQsZ-dakGWU@z>

---
 pkgs/by-name/fe/fetch/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fe/fetch/package.nix b/pkgs/by-name/fe/fetch/package.nix
index 5d286d805c47..ef692c623502 100644
--- a/pkgs/by-name/fe/fetch/package.nix
+++ b/pkgs/by-name/fe/fetch/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fetch";
-  version = "2.3.0";
+  version = "3.0.0";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "areofyl";
     repo = "fetch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YEHvV07d02SzYO+lGT0Q+NkVoQNqxapBZfh44NOf/cw=";
+    hash = "sha256-C++blAWwUyGgNe32jXySATX4I/bbkFTXwuBNkWAgZUw=";
   };
 
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
