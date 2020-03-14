From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] nixos/tests/installer: add missing dependency to image
Date: Sat, 14 Mar 2020 19:46:13 +0000
Message-ID: <82609.patch.abe537732a14@nixpkgs.nixlore.dev>
In-Reply-To: <82609@nixpkgs.nixlore.dev>
References: <82609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82609/commits/abe537732a147994a204309fae8c9cc671b602e1
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unbreaks nixosTests.installer.simple.
---
 nixos/tests/installer.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 30a5b5c45b36..364c69fcf09a 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -313,6 +313,7 @@ let
             docbook5
             docbook_xsl_ns
             kmod.dev
+            libarchive.dev
             libxml2.bin
             libxslt.bin
             nixos-artwork.wallpapers.simple-dark-gray-bottom
