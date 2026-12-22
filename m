From: "Antonio Spadaro" <9268789+ilovelinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/33] python3Packages.huepy: remove tochiaha from maintainers
Date: Tue, 22 Dec 2026 19:13:52 +0000
Message-ID: <606072.patch.f6a90c5a7e57@nixpkgs.nixlore.dev>
In-Reply-To: <606072@nixpkgs.nixlore.dev>
References: <606072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606072/commits/f6a90c5a7e5727bbc3422f5bccf20206c979c22f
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
