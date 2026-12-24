From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.flycast: 0-unstable-2026-12-12 -> 0-unstable-2026-12-24
Date: Thu, 24 Dec 2026 12:16:27 +0000
Message-ID: <606886.patch.1c16099ca0f6@nixpkgs.nixlore.dev>
In-Reply-To: <606886@nixpkgs.nixlore.dev>
References: <606886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606886/commits/1c16099ca0f66b556efa368b417e7023acb46e77
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/flycast.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/flycast.nix b/pkgs/by-name/li/libretroPackages/cores/flycast.nix
index d6b7647f551a..e0a71675e9c0 100644
--- a/pkgs/by-name/li/libretroPackages/cores/flycast.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/flycast.nix
@@ -8,13 +8,13 @@
 }:
 mkLibretroCore {
   core = "flycast";
-  version = "0-unstable-2026-12-12";
+  version = "0-unstable-2026-12-24";
 
   src = fetchFromGitHub {
     owner = "flyinghead";
     repo = "flycast";
-    rev = "3ca60892cc2d852cec41a49f9398ec0cf22ed15b";
-    hash = "sha256-77VchoBnMh3y722XhAlK8RLNZQyUjKWMhrcg00+DmIc=";
+    rev = "b515623c6a88a10b76417891119cbe5c02faee23";
+    hash = "sha256-G14DH7uPsQpcAdJCATi3XVGXU17eubVy83iqOjLv9UI=";
     fetchSubmodules = true;
   };
 
