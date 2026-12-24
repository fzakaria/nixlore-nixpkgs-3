From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] liquidprompt: install prompt templates
Date: Thu, 24 Dec 2026 16:06:23 +0000
Message-ID: <606964.patch.a49ce8b116c7@nixpkgs.nixlore.dev>
In-Reply-To: <606964@nixpkgs.nixlore.dev>
References: <606964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606964/commits/a49ce8b116c7ccabf68c8dfc9ee3d0d28bb5c682
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224160623.CCdazrJav_Vtui-eXdykp6ETQxP3oly5sHR0FbDAog8@z>

---
 pkgs/by-name/li/liquidprompt/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/liquidprompt/package.nix b/pkgs/by-name/li/liquidprompt/package.nix
index de0bc15e478c..9c09bd104d3a 100644
--- a/pkgs/by-name/li/liquidprompt/package.nix
+++ b/pkgs/by-name/li/liquidprompt/package.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     tools/config-from-doc.sh --verbose > $out/share/doc/liquidprompt/liquidpromptrc-dist
 
     mkdir -p $out/share/liquidprompt
-    cp -a themes $out/share/liquidprompt/
+    cp -a themes templates $out/share/liquidprompt/
 
     mkdir -p $out/share/liquidprompt/contrib
     cp -a contrib/presets $out/share/liquidprompt/contrib/
