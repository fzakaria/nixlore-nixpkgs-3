From: "Stefan Siegl" <stefan.siegl@mayflower.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] v8_6_x: 6.2.414.15 -> 6.2.414.27
Date: Sun, 24 Sep 2017 10:02:30 +0000
Message-ID: <29726.patch.e9609f25b3ad@nixpkgs.nixlore.dev>
In-Reply-To: <29726@nixpkgs.nixlore.dev>
References: <29726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29726/commits/e9609f25b3adf9b86c9b3b910c79188e9691e3b9
X-GitHub-Login: stesie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/v8/6_x.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/v8/6_x.nix b/pkgs/development/libraries/v8/6_x.nix
index dc6a559d287e..4095ff20c2bc 100644
--- a/pkgs/development/libraries/v8/6_x.nix
+++ b/pkgs/development/libraries/v8/6_x.nix
@@ -96,7 +96,7 @@ in
 
 stdenv.mkDerivation rec {
   name = "v8-${version}";
-  version = "6.2.414.15";
+  version = "6.2.414.27";
 
   inherit doCheck;
 
@@ -104,7 +104,7 @@ stdenv.mkDerivation rec {
     owner = "v8";
     repo = "v8";
     rev = version;
-    sha256 = "1c1pjj72mj097rak2zsmm2iqn00iw93dc6gvxd89p4lbfaiilsn8";
+    sha256 = "15zrb9bcpnhljhrilqnjaak3a4xnhj8li6ra12g3gkrw3fzir9a2";
   };
 
   postUnpack = ''
