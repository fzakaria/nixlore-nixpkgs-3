From: "Antonio Spadaro" <9268789+ilovelinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/33] python3Packages.sphinxcontrib-jinjadomain: remove tochiaha from maintainers
Date: Tue, 22 Dec 2026 19:13:59 +0000
Message-ID: <606072.patch.17131b3c0f40@nixpkgs.nixlore.dev>
In-Reply-To: <606072@nixpkgs.nixlore.dev>
References: <606072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606072/commits/17131b3c0f404e9eafb15c12f637f17d32a893ae
X-GitHub-Login: ilovelinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinxcontrib-jinjadomain/default.nix        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/sphinxcontrib-jinjadomain/default.nix b/pkgs/development/python-modules/sphinxcontrib-jinjadomain/default.nix
index 172230d2306d..c4325ebae7bc 100644
--- a/pkgs/development/python-modules/sphinxcontrib-jinjadomain/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-jinjadomain/default.nix
@@ -32,7 +32,7 @@ buildPythonPackage rec {
     description = "Sphinx domain for describing jinja templates";
     homepage = "https://github.com/offlinehacker/sphinxcontrib.jinjadomain";
     license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ tochiaha ];
+    maintainers = [ ];
     mainProgram = "sphinxcontrib-jinjadomain";
   };
 }
