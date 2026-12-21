From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] knxd: 0.14.78 -> 0.20.1
Date: Mon, 21 Dec 2026 13:28:21 +0000
Message-ID: <605536.patch.3547aeaf0903@nixpkgs.nixlore.dev>
In-Reply-To: <605536@nixpkgs.nixlore.dev>
References: <605536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605536/commits/3547aeaf090392921df25a3ae62a2baa4bdc7d93
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kn/knxd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kn/knxd/package.nix b/pkgs/by-name/kn/knxd/package.nix
index d8c8df984522..ac2b911fc1e5 100644
--- a/pkgs/by-name/kn/knxd/package.nix
+++ b/pkgs/by-name/kn/knxd/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "knxd";
-  version = "0.14.78";
+  version = "0.20.1";
 
   src = fetchFromGitHub {
     owner = "knxd";
     repo = "knxd";
     tag = finalAttrs.version;
-    hash = "sha256-VA7310cQE+8QEFbt+ydOBA44vbTw28TmjWBu06zgxfE=";
+    hash = "sha256-pzvZ0inpRVBallKtotp9viv57JGG+joK+JGXhJBVziw=";
   };
 
   postPatch = ''
