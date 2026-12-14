From: "PapayaJackal" <145766029+PapayaJackal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roundcubePlugins.carddav: 5.1.3 -> 5.1.5
Date: Mon, 14 Dec 2026 22:57:47 +0000
Message-ID: <602541.patch.7e78e993a1a3@nixpkgs.nixlore.dev>
In-Reply-To: <602541@nixpkgs.nixlore.dev>
References: <602541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602541/commits/7e78e993a1a3f754f71fa2852c9c5b34cad64a42
X-GitHub-Login: PapayaJackal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/roundcube/plugins/carddav/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/roundcube/plugins/carddav/default.nix b/pkgs/by-name/ro/roundcube/plugins/carddav/default.nix
index 25013b5330d9..8cbf3a43e6e3 100644
--- a/pkgs/by-name/ro/roundcube/plugins/carddav/default.nix
+++ b/pkgs/by-name/ro/roundcube/plugins/carddav/default.nix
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
