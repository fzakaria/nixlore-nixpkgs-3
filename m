From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wireshark: update homepage URL
Date: Sat, 11 May 2013 20:19:05 +0000
Message-ID: <524.patch.3b6a347bea24@nixpkgs.nixlore.dev>
In-Reply-To: <524@nixpkgs.nixlore.dev>
References: <524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524/commits/3b6a347bea249eca1a67679d1fe1b43caed404a6
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/sniffers/wireshark/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/sniffers/wireshark/default.nix b/pkgs/applications/networking/sniffers/wireshark/default.nix
index 05be0fbe45a1..31ec394b2dcc 100644
--- a/pkgs/applications/networking/sniffers/wireshark/default.nix
+++ b/pkgs/applications/networking/sniffers/wireshark/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation {
   configureFlags = "--disable-usr-local --with-ssl --enable-threads --enable-packet-editor";
 
   meta = {
-    homepage = "http://sourceforge.net/projects/wireshark/";
+    homepage = http://www.wireshark.org/;
     description = "a powerful network protocol analyzer";
     license = stdenv.lib.licenses.gpl2;
 
