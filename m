From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/18] unit: update php module config
Date: Sat, 08 Dec 2018 15:36:30 +0000
Message-ID: <51738.patch.bfe31dfdcd8c@nixpkgs.nixlore.dev>
In-Reply-To: <51738@nixpkgs.nixlore.dev>
References: <51738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51738/commits/bfe31dfdcd8c37963be69944e50c9b3eb9025106
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 888c2740822a..64ef63f55ab8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7881,6 +7881,8 @@ in
     config.php.embed = true;
     config.php.apxs2 = false;
     config.php.systemd = false;
+    config.php.phpdbg = false;
+    config.php.cgi = false;
     config.php.fpm = false;
   };
 
@@ -7888,6 +7890,8 @@ in
     config.php.embed = true;
     config.php.apxs2 = false;
     config.php.systemd = false;
+    config.php.phpdbg = false;
+    config.php.cgi = false;
     config.php.fpm = false;
   };
 
@@ -7895,6 +7899,8 @@ in
     config.php.embed = true;
     config.php.apxs2 = false;
     config.php.systemd = false;
+    config.php.phpdbg = false;
+    config.php.cgi = false;
     config.php.fpm = false;
   };
 
