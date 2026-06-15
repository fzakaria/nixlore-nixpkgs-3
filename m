From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/by-name/ya/yanone-kaffeesatz/package.nix
Date: Mon, 15 Jun 2026 00:50:48 +0000
Message-ID: <531833.patch.6faad4b98d2d@nixpkgs.nixlore.dev>
In-Reply-To: <531833@nixpkgs.nixlore.dev>
References: <531833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531833/commits/6faad4b98d2dd815c7fca1874e1f3d68ffa3fe5e
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Angel J <78835633+iamanaws@users.noreply.github.com>
---
 pkgs/by-name/ya/yanone-kaffeesatz/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ya/yanone-kaffeesatz/package.nix b/pkgs/by-name/ya/yanone-kaffeesatz/package.nix
index 08edc89af3da..9cf3e9b02b92 100644
--- a/pkgs/by-name/ya/yanone-kaffeesatz/package.nix
+++ b/pkgs/by-name/ya/yanone-kaffeesatz/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
-  yq-go,
   python3Packages,
   installFonts,
 }:
