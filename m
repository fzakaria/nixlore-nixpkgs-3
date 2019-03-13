From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/17] Update to 0.21.9
Date: Wed, 13 Mar 2019 22:35:18 +0000
Message-ID: <57608.patch.034ed388c96b@nixpkgs.nixlore.dev>
In-Reply-To: <57608@nixpkgs.nixlore.dev>
References: <57608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57608/commits/034ed388c96b2f1d62051970f1e94c2f6e603e13
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mpd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/mpd/default.nix b/pkgs/servers/mpd/default.nix
index 44fc71b2ecd7..59357cd4db89 100644
--- a/pkgs/servers/mpd/default.nix
+++ b/pkgs/servers/mpd/default.nix
@@ -22,7 +22,7 @@
 
 let
   major = "0.21";
-  minor = "8";
+  minor = "9";
 
   lib = stdenv.lib;
   mkDisable = f: "-D${f}=disabled";
@@ -103,7 +103,7 @@ let
         owner  = "MusicPlayerDaemon";
         repo   = "MPD";
         rev    = "v${version}";
-        sha256 = "1wh2l94072k0n8n7lb4c844azkaw2d9xsxrznv04f0x7p8dldg8x";
+        sha256 = "1qiigs62pima7pxb6fa7jm0xbgvb7897v89qcl8y2g3gm7sim7g2";
       };
 
       buildInputs = [ glib boost ]
