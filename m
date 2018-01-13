From: =?utf-8?q?Miguel_Madrid_Menc=C3=ADa?= <mimadrid@ucm.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gephi: 0.9.1 -> 0.9.2
Date: Sat, 13 Jan 2018 22:20:53 +0000
Message-ID: <33839.patch.111d4dbc06c6@nixpkgs.nixlore.dev>
In-Reply-To: <33839@nixpkgs.nixlore.dev>
References: <33839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33839/commits/111d4dbc06c6f29e9ce01bcc5e2e2c001679fb9c
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/misc/gephi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/misc/gephi/default.nix b/pkgs/applications/science/misc/gephi/default.nix
index 6736ce758973..82b95132d880 100644
--- a/pkgs/applications/science/misc/gephi/default.nix
+++ b/pkgs/applications/science/misc/gephi/default.nix
@@ -2,13 +2,13 @@
 
 with stdenv.lib;
 
-let version = "0.9.1"; in
+let version = "0.9.2"; in
 stdenv.mkDerivation {
   name = "gephi-${version}";
 
   src = fetchurl {
     url = "https://github.com/gephi/gephi/releases/download/v${version}/gephi-${version}-linux.tar.gz";
-    sha256 = "f1d54157302df05a53b94e1518880c949c43ba4ab21e52d57f3edcbdaa06c7ee";
+    sha256 = "1wr3rka8j2y10nnwbg27iaxkbrp4d7d07ccs9n94yqv6wqawj5z8";
   };
 
   meta = {
