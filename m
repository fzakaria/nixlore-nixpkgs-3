From: "samsonan-it" <38407940+samsonan-it@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neo.map: fix URL
Date: Sun, 19 May 2019 08:16:15 +0000
Message-ID: <61698.patch.a392bc12264d@nixpkgs.nixlore.dev>
In-Reply-To: <61698@nixpkgs.nixlore.dev>
References: <61698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61698/commits/a392bc12264d3c2cc21b3cfc13f637b9ed3e169d
X-GitHub-Login: Taeradan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current URL is no longer available.
---
 pkgs/os-specific/linux/kbd/keymaps.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kbd/keymaps.nix b/pkgs/os-specific/linux/kbd/keymaps.nix
index ecb7045ed278..32c9f6906806 100644
--- a/pkgs/os-specific/linux/kbd/keymaps.nix
+++ b/pkgs/os-specific/linux/kbd/keymaps.nix
@@ -24,7 +24,8 @@
 
     src = fetchurl {
       name = "neo.map";
-      url = "https://svn.neo-layout.org/linux/console/neo.map?r=${version}";
+      url = "https://raw.githubusercontent.com/neo-layout/neo-layout/"
+          + "a0dee06fed824abfad658b7f10e6d907b270be0a/linux/console/neo.map";
       sha256 = "19mfrd31vzpsjiwc7pshxm0b0sz5dd17xrz6k079cy4im1vf0r4g";
     };
 
