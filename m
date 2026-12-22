From: "Antonio Spadaro" <9268789+ilovelinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/33] python3Packages.cpe: remove tochiaha from maintainers
Date: Tue, 22 Dec 2026 19:13:48 +0000
Message-ID: <606072.patch.46ef66df3ae2@nixpkgs.nixlore.dev>
In-Reply-To: <606072@nixpkgs.nixlore.dev>
References: <606072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606072/commits/46ef66df3ae2705a3e8990a07acd66c2e25f86a0
X-GitHub-Login: ilovelinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cpe/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cpe/default.nix b/pkgs/development/python-modules/cpe/default.nix
index ab9f127d9340..6e80daf72ecf 100644
--- a/pkgs/development/python-modules/cpe/default.nix
+++ b/pkgs/development/python-modules/cpe/default.nix
@@ -29,6 +29,6 @@ buildPythonPackage rec {
     description = "Common platform enumeration for python";
     homepage = "https://github.com/nilp0inter/cpe";
     license = lib.licenses.lgpl3Plus;
-    maintainers = with lib.maintainers; [ tochiaha ];
+    maintainers = [ ];
   };
 }
