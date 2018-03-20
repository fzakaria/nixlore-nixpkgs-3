From: "Patrick Hilhorst" <philhorst@science.ru.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Fixed license
Date: Tue, 20 Mar 2018 22:01:16 +0000
Message-ID: <37495.patch.7162e19143a2@nixpkgs.nixlore.dev>
In-Reply-To: <37495@nixpkgs.nixlore.dev>
References: <37495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37495/commits/7162e19143a29938d1742fc99f0467a3899d9681
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mdv/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mdv/default.nix b/pkgs/development/python-modules/mdv/default.nix
index 1d2273ab12a5..e0cee4298c3e 100644
--- a/pkgs/development/python-modules/mdv/default.nix
+++ b/pkgs/development/python-modules/mdv/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   meta = with stdenv.lib; {
     homepage = https://github.com/axiros/terminal_markdown_viewer;
     description = "Terminal Markdown Viewer";
-    license = licenses.bsd;
+    license = licenses.bsd3;
     maintainers = with maintainers; [ synthetica ];
   };
 }
