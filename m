From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pantheon.granite7: 7.8.1 -> 7.9.0
Date: Wed, 23 Dec 2026 19:49:44 +0000
Message-ID: <606595.patch.e1185b25aa8b@nixpkgs.nixlore.dev>
In-Reply-To: <606595@nixpkgs.nixlore.dev>
References: <606595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606595/commits/e1185b25aa8b99247e3d5187e648e1c37234855a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/pantheon/libraries/granite/7/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/pantheon/libraries/granite/7/default.nix b/pkgs/desktops/pantheon/libraries/granite/7/default.nix
index 42fdfce18f9b..1cb2070b34b1 100644
--- a/pkgs/desktops/pantheon/libraries/granite/7/default.nix
+++ b/pkgs/desktops/pantheon/libraries/granite/7/default.nix
@@ -20,7 +20,7 @@
 
 stdenv.mkDerivation rec {
   pname = "granite";
-  version = "7.8.1";
+  version = "7.9.0";
 
   outputs = [
     "out"
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
     owner = "elementary";
     repo = "granite";
     tag = version;
-    hash = "sha256-Hk5EiTMsSOg2eQQCbILDoibcmfS+4N//4go6rc06Qwc=";
+    hash = "sha256-98sJwsi9yKqMSrwdwRV1WSDac+7acpc1W9dlM/jrC4Q=";
   };
 
   nativeBuildInputs = [
