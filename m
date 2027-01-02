From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glow: 3.1.0 -> 3.1.1
Date: Sat, 02 Jan 2027 04:01:00 +0000
Message-ID: <610423.patch.28b731396c6e@nixpkgs.nixlore.dev>
In-Reply-To: <610423@nixpkgs.nixlore.dev>
References: <610423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610423/commits/28b731396c6e6514a14b66452bc1b2fdd4e377d1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glow/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gl/glow/package.nix b/pkgs/by-name/gl/glow/package.nix
index ad9da46ffebe..4f87a342b132 100644
--- a/pkgs/by-name/gl/glow/package.nix
+++ b/pkgs/by-name/gl/glow/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "glow";
-  version = "3.1.0";
+  version = "3.1.1";
 
   src = fetchFromGitHub {
     owner = "charmbracelet";
     repo = "glow";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-zLD6bUWxGmKmgOSKKlxReKomWt/avLRVeSR/b9pTLsc=";
+    hash = "sha256-yt0ZDaeEI8FsaEoTYW1Yo9RcpLRDi/ol0sih1y5IFSM=";
   };
 
-  vendorHash = "sha256-YgfNleFT9/i18CCdKxg+bUX9pYlAsr6hCa1CJuurT4w=";
+  vendorHash = "sha256-s9oteRuIhlDgDPt07jNYrrU+5hp1gMpo1Kg4jhbSNuE=";
 
   nativeBuildInputs = [ installShellFiles ];
 
