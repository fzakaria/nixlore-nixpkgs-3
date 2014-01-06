From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/16] miro: keep quotes
Date: Mon, 06 Jan 2014 22:49:27 +0000
Message-ID: <1467.patch.dfa8ac64ad35@nixpkgs.nixlore.dev>
In-Reply-To: <1467@nixpkgs.nixlore.dev>
References: <1467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1467/commits/dfa8ac64ad35cb8525d441f7ae92911b4b367074
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/miro/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/miro/default.nix b/pkgs/applications/video/miro/default.nix
index 516f12f20511..14aeca62a710 100644
--- a/pkgs/applications/video/miro/default.nix
+++ b/pkgs/applications/video/miro/default.nix
@@ -54,7 +54,7 @@ buildPythonPackage rec {
   '';
 
   postInstall = ''
-    mv $out/bin/miro.real $out/bin/miro
+    mv "$out/bin/miro.real" "$out/bin/miro"
   '';
 
   buildInputs = [
