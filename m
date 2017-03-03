From: "Evan Danaher" <github@edanaher.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python-packages: Fix metadata for progressbar2
Date: Fri, 03 Mar 2017 14:19:18 +0000
Message-ID: <23445.patch.f9d72783ce93@nixpkgs.nixlore.dev>
In-Reply-To: <23445@nixpkgs.nixlore.dev>
References: <23445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23445/commits/f9d72783ce93b1476262fe5026d4fdbbc4fa5f7a
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1381e2c1c576..c1d083babf5f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16283,9 +16283,9 @@ in {
     };
 
     meta = {
-      homepage = https://pypi.python.org/pypi/progressbar2;
+      homepage = https://github.com/WoLpH/python-progressbar;
       description = "Provides visual (yet text based) progress to long running operations";
-      license = licenses.bsd;
+      license = licenses.bsd3;
       maintainers = with maintainers; [ edanaher ];
     };
   });
