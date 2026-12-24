From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] xvfb: drop unused fetchurl arg
Date: Thu, 24 Dec 2026 18:40:28 +0000
Message-ID: <606994.patch.78c8ef29e193@nixpkgs.nixlore.dev>
In-Reply-To: <606994@nixpkgs.nixlore.dev>
References: <606994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606994/commits/78c8ef29e1934863fdc2f42c8e91587c8b1ee893
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xv/xvfb/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/xv/xvfb/package.nix b/pkgs/by-name/xv/xvfb/package.nix
index a36bc81dcb4c..a9dd5c86925a 100644
--- a/pkgs/by-name/xv/xvfb/package.nix
+++ b/pkgs/by-name/xv/xvfb/package.nix
@@ -3,7 +3,6 @@
 {
   lib,
   stdenv,
-  fetchurl,
   meson,
   ninja,
   pkg-config,
