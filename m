From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] node_webkit: fix hash for i686-linux
Date: Sat, 19 Apr 2014 07:47:36 +0000
Message-ID: <2316.patch.5f003555f08e@nixpkgs.nixlore.dev>
In-Reply-To: <2316@nixpkgs.nixlore.dev>
References: <2316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2316/commits/5f003555f08e8ee1e397388af033548d899f739b
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/node-webkit/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/node-webkit/default.nix b/pkgs/development/tools/node-webkit/default.nix
index 326e53228466..be125801bd50 100644
--- a/pkgs/development/tools/node-webkit/default.nix
+++ b/pkgs/development/tools/node-webkit/default.nix
@@ -22,7 +22,7 @@ in stdenv.mkDerivation rec {
     url = "https://s3.amazonaws.com/node-webkit/v${version}/node-webkit-v${version}-linux-${bits}.tar.gz";
     sha256 = if bits == "x64" then
       "91229edfb03349306c5ce101fdab2de55f7473cc7c36367e9611a0527d2ef591" else
-      "b0b29b4e75cd4b1aaecf7f4716216edcfc5947516744e2eaeae38bec1d03cea1";
+      "12axppynangh0q72swzqcmz2blncgm2dw9n489313ybnp2p42hnp";
   };
 
   patchPhase = ''
