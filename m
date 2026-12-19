From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bootterm: 0.5 -> 0.6
Date: Sat, 19 Dec 2026 15:15:40 +0000
Message-ID: <604702.patch.bfaea6b74624@nixpkgs.nixlore.dev>
In-Reply-To: <604702@nixpkgs.nixlore.dev>
References: <604702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604702/commits/bfaea6b74624994a8b1096f0329fe13f7fbc1172
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bootterm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bo/bootterm/package.nix b/pkgs/by-name/bo/bootterm/package.nix
index d5eab948805e..8712f381277b 100644
--- a/pkgs/by-name/bo/bootterm/package.nix
+++ b/pkgs/by-name/bo/bootterm/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bootterm";
-  version = "0.5";
+  version = "0.6";
 
   src = fetchFromGitHub {
     owner = "wtarreau";
     repo = "bootterm";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-AYpO2Xcd51B2qVUWoyI190BV0pIdA3HfuQJPzJ4yT/U=";
+    hash = "sha256-fbqAN3ffGlg9fImO8V2OILDIPzCb6fHhXAOY/UczHfE=";
   };
 
   makeFlags = [ "PREFIX=$(out)" ];
