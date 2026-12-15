From: "PapayaJackal" <145766029+PapayaJackal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roundcubePlugins.carddav: 5.1.3 -> 5.1.5
Date: Tue, 15 Dec 2026 07:21:59 +0000
Message-ID: <602660.patch.cdb58de6142a@nixpkgs.nixlore.dev>
In-Reply-To: <602660@nixpkgs.nixlore.dev>
References: <602660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602660/commits/cdb58de6142ab7c6632ff91a78741ebd91c5f836
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7e78e993a1a3f754f71fa2852c9c5b34cad64a42)
---
 pkgs/servers/roundcube/plugins/carddav/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/roundcube/plugins/carddav/default.nix b/pkgs/servers/roundcube/plugins/carddav/default.nix
index 25013b5330d9..8cbf3a43e6e3 100644
--- a/pkgs/servers/roundcube/plugins/carddav/default.nix
+++ b/pkgs/servers/roundcube/plugins/carddav/default.nix
@@ -2,10 +2,10 @@
 
 roundcubePlugin rec {
   pname = "carddav";
-  version = "5.1.3";
+  version = "5.1.5";
 
   src = fetchzip {
     url = "https://github.com/mstilkerich/rcmcarddav/releases/download/v${version}/carddav-v${version}.tar.gz";
-    sha256 = "sha256-INWMFNVs+hDJb0tYjmM3x6JtXpR6WAwPn2ZuVuDzjXo=";
+    sha256 = "sha256-v+3qVVr+FvrX0OnDyD1uOtDhhFKw+Lh1ALx4yoi6iig=";
   };
 }
