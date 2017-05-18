From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] typora: adapt description
Date: Thu, 18 May 2017 17:45:10 +0000
Message-ID: <25899.patch.fdd5cf68a0bc@nixpkgs.nixlore.dev>
In-Reply-To: <25899@nixpkgs.nixlore.dev>
References: <25899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25899/commits/fdd5cf68a0bc42e71628a8f62dcac377c8ed905a
X-GitHub-Login: jensbin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/typora/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/typora/default.nix b/pkgs/applications/editors/typora/default.nix
index 12f24009bce5..442a2e2224e4 100644
--- a/pkgs/applications/editors/typora/default.nix
+++ b/pkgs/applications/editors/typora/default.nix
@@ -79,7 +79,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with stdenv.lib; {
-    description = "Typora - a minimal Markdown reading & writing app.";
+    description = "A minimal Markdown reading & writing app";
     homepage = "https://typora.io";
     license = licenses.free;
     maintainers = with stdenv.lib.maintainers; [ jensbin ];
