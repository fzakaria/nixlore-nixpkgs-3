From: "Antonio Spadaro" <9268789+ilovelinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/33] python3Packages.huepy: remove tochiaha from maintainers
Date: Tue, 22 Dec 2026 19:13:52 +0000
Message-ID: <606072.patch.21a7b3e0fef5@nixpkgs.nixlore.dev>
In-Reply-To: <606072@nixpkgs.nixlore.dev>
References: <606072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606072/commits/21a7b3e0fef5dce53d5ca4edabd333e08b601067
X-GitHub-Login: ilovelinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/huepy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/huepy/default.nix b/pkgs/development/python-modules/huepy/default.nix
index 541011ea2b50..8892e3ed40e8 100644
--- a/pkgs/development/python-modules/huepy/default.nix
+++ b/pkgs/development/python-modules/huepy/default.nix
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     description = "Print awesomely in terminals";
     homepage = "https://pypi.org/project/huepy/";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ tochiaha ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
   };
 }
