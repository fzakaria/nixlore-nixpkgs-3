From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] mkchromecast: use date for version
Date: Wed, 10 Apr 2019 21:31:36 +0000
Message-ID: <59280.patch.1fe3b1ad339c@nixpkgs.nixlore.dev>
In-Reply-To: <59280@nixpkgs.nixlore.dev>
References: <59280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59280/commits/1fe3b1ad339c7b9296b1c9e6eeb7ca87186ec0a1
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/mkchromecast/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/mkchromecast/default.nix b/pkgs/applications/misc/mkchromecast/default.nix
index d269a1d4018d..8c743c29565e 100644
--- a/pkgs/applications/misc/mkchromecast/default.nix
+++ b/pkgs/applications/misc/mkchromecast/default.nix
@@ -3,11 +3,11 @@
 , vorbis-tools, sox, lame, flac, faac, ffmpeg }:
 buildPythonApplication rec {
   pname = "mkchromecast";
-  version = "5872a246f0610b74fc2b197eb02dc91b96fb68cc";
+  version = "unstable-2019-04-07";
   src = fetchFromGitHub {
     owner  = "muammar";
     repo   = "mkchromecast";
-    rev    = version;
+    rev    = "5872a246f0610b74fc2b197eb02dc91b96fb68cc";
     sha256 = "05ldgx583s4b3qqn2r3sj7wjmfdqndkm59g2bwdkpz7pbcahkfmr";
   };
 
