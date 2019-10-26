From: "Louis Taylor" <louis@kragniz.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openrw: 2017-09-17 -> 2019-10-26
Date: Sat, 26 Oct 2019 17:37:44 +0000
Message-ID: <72037.patch.3affc7fb8fb0@nixpkgs.nixlore.dev>
In-Reply-To: <72037@nixpkgs.nixlore.dev>
References: <72037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72037/commits/3affc7fb8fb0226ab314342ecc2986c35f0ce0e2
X-GitHub-Login: kragniz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/openrw/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/openrw/default.nix b/pkgs/games/openrw/default.nix
index f35077c084aa..eae29722b6be 100644
--- a/pkgs/games/openrw/default.nix
+++ b/pkgs/games/openrw/default.nix
@@ -2,13 +2,13 @@
 , SDL2, boost, ffmpeg }:
 
 stdenv.mkDerivation {
-  version = "2017-09-17";
+  version = "2019-10-26";
   pname = "openrw";
 
   src = fetchgit {
     url = "https://github.com/rwengine/openrw";
-    rev = "11e90c61e56b60240251cd080f175ddff7d7a101";
-    sha256 = "16qklk9yc4ssxxkicxvww4gmg1c7cm6vhyilyv287vhz1fq9sz49";
+    rev = "51b7264744d1aaa20de3b86a7a4e92a9930881ba";
+    sha256 = "04s088wfxkfmb4dxdvad611yxj8smxlnxdm5xy81zldfzybvx8dg";
     fetchSubmodules = true;
   };
 
