From: "Erik Hahn" <erik_hahn@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qutebrowser: fix license
Date: Tue, 23 Jun 2015 22:11:58 +0000
Message-ID: <8475.patch.d6acec03bbbc@nixpkgs.nixlore.dev>
In-Reply-To: <8475@nixpkgs.nixlore.dev>
References: <8475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8475/commits/d6acec03bbbc883555f24ad28ce3d28a181d67e5
X-GitHub-Login: novahahn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/qutebrowser/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
index da514c614b03..d97f36f1151f 100644
--- a/pkgs/applications/networking/browsers/qutebrowser/default.nix
+++ b/pkgs/applications/networking/browsers/qutebrowser/default.nix
@@ -20,6 +20,6 @@ buildPythonPackage {
     meta = {
       homepage = https://github.com/The-Compiler/qutebrowser;
       description = "Keyboard-focused browser with a minimal GUI";
-      license = stdenv.lib.licenses.gpl3;
+      license = stdenv.lib.licenses.gpl3Plus;
   };
 }
