From: "Antonio Spadaro" <9268789+ilovelinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/33] python3Packages.json2html: remove tochiaha from maintainers
Date: Tue, 22 Dec 2026 19:13:54 +0000
Message-ID: <606072.patch.2d60f7af9cff@nixpkgs.nixlore.dev>
In-Reply-To: <606072@nixpkgs.nixlore.dev>
References: <606072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606072/commits/2d60f7af9cffebba305f3bd6f86efd41ab75b73a
X-GitHub-Login: ilovelinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/json2html/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/json2html/default.nix b/pkgs/development/python-modules/json2html/default.nix
index 8a7ef46d7241..ab7dd7e775d4 100644
--- a/pkgs/development/python-modules/json2html/default.nix
+++ b/pkgs/development/python-modules/json2html/default.nix
@@ -29,6 +29,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/softvar/json2html";
     changelog = "https://github.com/softvar/json2html/releases/tag/v${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ tochiaha ];
+    maintainers = [ ];
   };
 }
