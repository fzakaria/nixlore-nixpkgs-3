From: "Evan Wallace" <mankarse.git@alethrea.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] allegro5: 5.2.2.0 -> 5.2.3.0
Date: Thu, 09 Nov 2017 12:47:00 +0000
Message-ID: <31439.patch.3c0f3cf07d13@nixpkgs.nixlore.dev>
In-Reply-To: <31439@nixpkgs.nixlore.dev>
References: <31439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31439/commits/3c0f3cf07d13dc94968b01628ee3801f08f63513
X-GitHub-Login: Mankarse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/allegro/5.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/allegro/5.nix b/pkgs/development/libraries/allegro/5.nix
index f1402e4ad9ed..dc2775b1979d 100644
--- a/pkgs/development/libraries/allegro/5.nix
+++ b/pkgs/development/libraries/allegro/5.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   name = "allegro-${version}";
-  version = "5.2.2.0";
+  version = "5.2.3.0";
 
   src = fetchFromGitHub {
     owner = "liballeg";
     repo = "allegro5";
     rev = version;
-    sha256 = "1sf0dr0ahrzsy6gzzpvys9d7d9w0grayhak4cyymjv7w857hf51m";
+    sha256 = "0bx240x0filalfarylqjgqf3g80c7dhzhy4m162swjlg0vjpgblr";
   };
 
   buildInputs = [
