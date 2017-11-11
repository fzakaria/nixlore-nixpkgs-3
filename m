From: "Mekeor Melire" <mekeor.melire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] st: add description and use https for homepage.
Date: Sat, 11 Nov 2017 04:04:41 +0000
Message-ID: <31514.patch.1baad86cb1fa@nixpkgs.nixlore.dev>
In-Reply-To: <31514@nixpkgs.nixlore.dev>
References: <31514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31514/commits/1baad86cb1fada4923e9fcaa68145b61e977ec88
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/st/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/st/default.nix b/pkgs/applications/misc/st/default.nix
index f44ed8a1a3ef..59e67fc65e2e 100644
--- a/pkgs/applications/misc/st/default.nix
+++ b/pkgs/applications/misc/st/default.nix
@@ -25,7 +25,8 @@ in stdenv.mkDerivation rec {
   '';
 
   meta = {
-    homepage = http://st.suckless.org/;
+    homepage = https://st.suckless.org/;
+    description = "Simple Terminal for X from Suckless.org Community";
     license = licenses.mit;
     maintainers = with maintainers; [viric andsild];
     platforms = platforms.linux;
