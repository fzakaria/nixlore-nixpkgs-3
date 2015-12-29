From: "Emery" <emery@v36.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ratox: fix src hash mismatch
Date: Tue, 29 Dec 2015 10:49:56 +0000
Message-ID: <12014.patch.b604318ad858@nixpkgs.nixlore.dev>
In-Reply-To: <12014@nixpkgs.nixlore.dev>
References: <12014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12014/commits/b604318ad85834f1368d531014a75b0b74b0b775
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/ratox/default.nix             | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/ratox/default.nix b/pkgs/applications/networking/instant-messengers/ratox/default.nix
index 238b7209799c..053e8a9c9739 100644
--- a/pkgs/applications/networking/instant-messengers/ratox/default.nix
+++ b/pkgs/applications/networking/instant-messengers/ratox/default.nix
@@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "http://git.2f30.org/ratox/snapshot/${name}.tar.gz";
-    sha256 = "1fm9b3clvnc2nf0pd1z8g08kfszwhk1ij1lyx57wl8vd51z4xsi5";
+    sha256 = "0xnw3zcz9frmcxqhwg38hhnsy1g5xl9yc19nl0vwi5awz8wqqy19";
   };
 
   buildInputs = [ libtoxcore ];
