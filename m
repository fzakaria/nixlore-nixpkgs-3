From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] vimix-cursors: use 0 as unstable prefix instead of date
Date: Sun, 27 Dec 2026 00:34:19 +0000
Message-ID: <607829.patch.aca9046127d5@nixpkgs.nixlore.dev>
In-Reply-To: <607829@nixpkgs.nixlore.dev>
References: <607829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607829/commits/aca9046127d59e74c32652484715d36776d6a167
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vimix-cursors/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/vi/vimix-cursors/package.nix b/pkgs/by-name/vi/vimix-cursors/package.nix
index fc331a52ded4..c26dfb08a232 100644
--- a/pkgs/by-name/vi/vimix-cursors/package.nix
+++ b/pkgs/by-name/vi/vimix-cursors/package.nix
@@ -8,7 +8,7 @@
 }:
 stdenvNoCC.mkDerivation {
   pname = "vimix-cursors";
-  version = "2020-02-24-unstable-2021-09-18";
+  version = "0-unstable-2021-09-18";
 
   src = fetchFromGitHub {
     owner = "vinceliuice";
