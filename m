From: "Masayuki Takeda" <mtakeda.enigsol@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fix 404-ing link
Date: Wed, 28 Feb 2018 05:17:50 +0000
Message-ID: <36107.patch.5ccac8b81900@nixpkgs.nixlore.dev>
In-Reply-To: <36107@nixpkgs.nixlore.dev>
References: <36107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36107/commits/5ccac8b81900b99a4abe61a248129e6f270b2ab9
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f7398cae68b5..e904bc54141f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8681,7 +8681,7 @@ in {
     '';
 
     meta = {
-      homepage = "https://falcao.it/HTTPretty/";
+      homepage = "https://github.com/gabrielfalcao/httpretty";
       description = "HTTP client request mocking tool";
       license = licenses.mit;
     };
@@ -16639,7 +16639,7 @@ in {
 
     meta = {
       description = "Utility belt for automated testing";
-      homepage = "http://falcao.it/sure/";
+      homepage = "https://github.com/gabrielfalcao/sure";
       license = licenses.gpl3Plus;
     };
   };
