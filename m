From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autoconf-archive: 2026.11.11 -> 2026.12.26
Date: Thu, 31 Dec 2026 16:22:54 +0000
Message-ID: <609890.patch.590ea53ccdf9@nixpkgs.nixlore.dev>
In-Reply-To: <609890@nixpkgs.nixlore.dev>
References: <609890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609890/commits/590ea53ccdf94d344efa05ac91c93d7ef5884b5a
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

announcement: https://lists.gnu.org/archive/html/info-gnu/2026-12/msg00013.html
---
 pkgs/by-name/au/autoconf-archive/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/au/autoconf-archive/package.nix b/pkgs/by-name/au/autoconf-archive/package.nix
index b560781c0168..ebc8b1359845 100644
--- a/pkgs/by-name/au/autoconf-archive/package.nix
+++ b/pkgs/by-name/au/autoconf-archive/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "autoconf-archive";
-  version = "2026.11.11";
+  version = "2026.12.26";
 
   src = fetchurl {
     url = "mirror://gnu/autoconf-archive/autoconf-archive-${finalAttrs.version}.tar.xz";
-    hash = "sha256-LBjxXis7t54JYisnOR3wfYYIzp8H+/x8EUP6aDiRqyY=";
+    hash = "sha256-ghlciXveQRQA0Vrdv3xt+MOSN+OuMkszbxvq87RzSak=";
   };
 
   strictDeps = true;
