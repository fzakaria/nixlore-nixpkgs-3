From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] nodejs_24: 24.23.0 -> 24.24.0
Date: Thu, 24 Dec 2026 09:41:43 +0000
Message-ID: <606832.patch.9f5e127ed174@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/9f5e127ed1740aa37495791dfbab6075f30d1f82
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094143.8aolMITVjGxAhcSDNnm97yLDPoUWRjvfml6s0h-G67U@z>

(cherry picked from commit e7536e883fd1e208c4e948bfc092520ee3cc7050)
---
 pkgs/development/web/nodejs/v24.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v24.nix b/pkgs/development/web/nodejs/v24.nix
index 247d7eda786e..38a698122766 100644
--- a/pkgs/development/web/nodejs/v24.nix
+++ b/pkgs/development/web/nodejs/v24.nix
@@ -25,8 +25,8 @@ let
       [ ];
 in
 buildNodejs {
-  version = "24.23.0";
-  sha256 = "762120ef4b869f99a4225f6b5c469a6f62e103569b4888ae0f56da82e14b404e";
+  version = "24.24.0";
+  sha256 = "8ee4652b61182ed3770d20d2d2e3ac9cdab571328ebd3f0289359ae2392fbbdd";
   patches =
     (lib.optional (!(stdenv.hostPlatform.emulatorAvailable buildPackages)) (fetchpatch2 {
       url = "https://raw.githubusercontent.com/buildroot/buildroot/2f0c31bffdb59fb224387e35134a6d5e09a81d57/package/nodejs/nodejs-src/0003-include-obj-name-in-shared-intermediate.patch";
