From: "Antonio Spadaro" <9268789+ilovelinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/33] python3Packages.pip-chill: remove tochiaha from maintainers
Date: Tue, 22 Dec 2026 19:13:56 +0000
Message-ID: <606072.patch.aed003780810@nixpkgs.nixlore.dev>
In-Reply-To: <606072@nixpkgs.nixlore.dev>
References: <606072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606072/commits/aed00378081021d1a54868693cbdd3c06121802e
X-GitHub-Login: ilovelinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pip-chill/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pip-chill/default.nix b/pkgs/development/python-modules/pip-chill/default.nix
index 313332565413..ae95f8aea9ff 100644
--- a/pkgs/development/python-modules/pip-chill/default.nix
+++ b/pkgs/development/python-modules/pip-chill/default.nix
@@ -36,7 +36,7 @@ buildPythonPackage rec {
     description = "More relaxed `pip freeze`";
     homepage = "https://github.com/rbanffy/pip-chill";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ tochiaha ];
+    maintainers = [ ];
     mainProgram = "pip-chill";
   };
 }
