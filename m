From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pocket-casts: 0.14.0 -> 0.15.0
Date: Thu, 24 Dec 2026 20:14:10 +0000
Message-ID: <607016.patch.d73f9bd65542@nixpkgs.nixlore.dev>
In-Reply-To: <607016@nixpkgs.nixlore.dev>
References: <607016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607016/commits/d73f9bd65542cef11826f7ae9c89689db6d50772
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pocket-casts/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/pocket-casts/package.nix b/pkgs/by-name/po/pocket-casts/package.nix
index fc669a8c8ef2..c83b44f3a09d 100644
--- a/pkgs/by-name/po/pocket-casts/package.nix
+++ b/pkgs/by-name/po/pocket-casts/package.nix
@@ -12,16 +12,16 @@ let
 in
 buildNpmPackage rec {
   pname = "pocket-casts";
-  version = "0.14.0";
+  version = "0.15.0";
 
   src = fetchFromGitHub {
     owner = "felicianotech";
     repo = "pocket-casts-desktop-app";
     rev = "v${version}";
-    hash = "sha256-UjSwIRN8dM/KYAm0jBXnDCX6Qb4I+vbPA5AA8JO3ODo=";
+    hash = "sha256-y3cPpJoJh2KkJK3AHz5Lv8vkOgYZhmizUc9gwtdZEgA=";
   };
 
-  npmDepsHash = "sha256-uEKU/7BXl54XxLheCewFsSWsatd7bJriD+1+4EKQAlc=";
+  npmDepsHash = "sha256-CNfBTJcROQ3k5QD7631Ox95VdBKNhKj1HApSoQtSMKM=";
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
 
