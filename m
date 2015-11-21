From: "Jude Taylor" <me@jude.bio>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] fix another evaluation issue
Date: Sat, 21 Nov 2015 19:18:30 +0000
Message-ID: <11193.patch.c9f77f2b487d@nixpkgs.nixlore.dev>
In-Reply-To: <11193@nixpkgs.nixlore.dev>
References: <11193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11193/commits/c9f77f2b487de1b627ee367ef17e25332bdf34a1
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b0c5277274d3..9d0b04fb7404 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9232,7 +9232,7 @@ let
     meta = {
       description = "A module for monitoring memory usage of a python program";
       homepage = http://pypi.python.org/pypi/memory_profiler;
-      license = licenses.bsd;
+      license = licenses.bsd3;
     };
   };
 
