From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pantheon.xdg-desktop-portal-pantheon: 8.3.0 -> 9.0.0
Date: Tue, 09 Jun 2026 04:55:23 +0000
Message-ID: <529768.patch.3e1e0184c1ed@nixpkgs.nixlore.dev>
In-Reply-To: <529768@nixpkgs.nixlore.dev>
References: <529768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529768/commits/3e1e0184c1ed28bfa75b8b67e7253c14e5de4cce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pantheon/services/xdg-desktop-portal-pantheon/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/pantheon/services/xdg-desktop-portal-pantheon/default.nix b/pkgs/desktops/pantheon/services/xdg-desktop-portal-pantheon/default.nix
index fb9b38ad73f0..3f334618c06d 100644
--- a/pkgs/desktops/pantheon/services/xdg-desktop-portal-pantheon/default.nix
+++ b/pkgs/desktops/pantheon/services/xdg-desktop-portal-pantheon/default.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xdg-desktop-portal-pantheon";
-  version = "8.3.0";
+  version = "9.0.0";
 
   src = fetchFromGitHub {
     owner = "elementary";
     repo = "portals";
     tag = finalAttrs.version;
-    hash = "sha256-V6Y2pFZ6fFU4NAqj8xEP7tw9MhjWycjMx/6rLTPQGbk=";
+    hash = "sha256-LtAFZXLFn+x7Myj5G2uBqQL7MO9BCKaTM8Ni0XKz79g=";
   };
 
   nativeBuildInputs = [
