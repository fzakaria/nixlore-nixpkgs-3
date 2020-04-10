From: "Dennis Gosnell" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/misc/memtest86-efi/default.nix
Date: Fri, 10 Apr 2020 03:28:56 +0000
Message-ID: <84875.patch.2cfe3d5b8dfe@nixpkgs.nixlore.dev>
In-Reply-To: <84875@nixpkgs.nixlore.dev>
References: <84875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84875/commits/2cfe3d5b8dfe5ab3333090a4c6f651b7a5a3d2e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Evils-Devils <30512529+Evils-Devils@users.noreply.github.com>
---
 pkgs/tools/misc/memtest86-efi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/memtest86-efi/default.nix b/pkgs/tools/misc/memtest86-efi/default.nix
index ed99017fc11d..9f029ee5ded3 100644
--- a/pkgs/tools/misc/memtest86-efi/default.nix
+++ b/pkgs/tools/misc/memtest86-efi/default.nix
@@ -5,7 +5,7 @@ stdenv.mkDerivation rec {
   version = "8.3";
 
   src = fetchzip {
-    # TODO: The latest version of memtest86 is actually 8.3, but the
+    # TODO: We're using the previous version of memtest86 because the
     # company developing memtest86 has stopped providing a versioned download
     # link for the latest version:
     #
