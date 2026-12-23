From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] odhcpd: 0-unstable-2026-12-06 -> 0-unstable-2026-12-20
Date: Wed, 23 Dec 2026 17:46:43 +0000
Message-ID: <606559.patch.9bcffc026ec4@nixpkgs.nixlore.dev>
In-Reply-To: <606559@nixpkgs.nixlore.dev>
References: <606559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606559/commits/9bcffc026ec454a2f8c656623333f22ea18955be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odhcpd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/od/odhcpd/package.nix b/pkgs/by-name/od/odhcpd/package.nix
index de6fdff5a33e..63792063cd26 100644
--- a/pkgs/by-name/od/odhcpd/package.nix
+++ b/pkgs/by-name/od/odhcpd/package.nix
@@ -16,14 +16,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "odhcpd";
-  version = "0-unstable-2026-12-06";
+  version = "0-unstable-2026-12-20";
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchgit {
     url = "https://git.openwrt.org/project/odhcpd.git";
-    rev = "2ff11d6b41d2bd53e6d5a2336694438e9b0e33a0";
-    hash = "sha256-gVc4J/ZGZYR8Qhf1HgKXB8Ji1m7Kp+/8iy7pP1lWHDg=";
+    rev = "666cf43f94699e55f2dcbe87b805e1548e4d658e";
+    hash = "sha256-bS/p3yLRAxzH9JqczS/B36Eeip5CtR6cJc1Sgtdg50k=";
   };
 
   nativeBuildInputs = [ cmake ];
