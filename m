From: "Antonio Spadaro" <9268789+ilovelinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/33] python3Packages.pycompliance: remove tochiaha from maintainers
Date: Tue, 22 Dec 2026 19:13:57 +0000
Message-ID: <606072.patch.31a589e10917@nixpkgs.nixlore.dev>
In-Reply-To: <606072@nixpkgs.nixlore.dev>
References: <606072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606072/commits/31a589e10917863b7cd14dc7ba25925b7fd513fe
X-GitHub-Login: ilovelinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pycompliance/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pycompliance/default.nix b/pkgs/development/python-modules/pycompliance/default.nix
index af1d976c0471..c19383834c39 100644
--- a/pkgs/development/python-modules/pycompliance/default.nix
+++ b/pkgs/development/python-modules/pycompliance/default.nix
@@ -28,6 +28,6 @@ buildPythonPackage rec {
     description = "Simply library to represent compliance benchmarks as tree structures";
     homepage = "https://github.com/rhmdnd/pycompliance";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ tochiaha ];
+    maintainers = [ ];
   };
 }
