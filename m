From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] vim-plugins: coffee-script: start version number with digit
Date: Sat, 18 Oct 2014 12:31:57 +0000
Message-ID: <4580.patch.24fdd3fcfbc4@nixpkgs.nixlore.dev>
In-Reply-To: <4580@nixpkgs.nixlore.dev>
References: <4580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4580/commits/24fdd3fcfbc4ef8316dab10c658e38858de9948f
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or else nix will see it as part of package name.
---
 pkgs/misc/vim-plugins/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
index 982ff301930d..1cce4f20fcdc 100644
--- a/pkgs/misc/vim-plugins/default.nix
+++ b/pkgs/misc/vim-plugins/default.nix
@@ -163,7 +163,7 @@ in rec
   };
 
   coffee-script = buildVimPlugin {
-    name = "coffee-script-v002";
+    name = "coffee-script-002";
     src = fetchurl {
       url = "https://github.com/vim-scripts/vim-coffee-script/archive/v002.tar.gz";
       sha256 = "1xln6i6jbbihcyp5bsdylr2146y41hmp2xf7wi001g2ymj1zdsc0";
