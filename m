From: "Andrey Golovizin" <ag@sologoc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pythonPackages.pymetar: add myself as maintainer
Date: Fri, 02 Mar 2018 16:02:07 +0000
Message-ID: <36224.patch.cc2aa6f3589e@nixpkgs.nixlore.dev>
In-Reply-To: <36224@nixpkgs.nixlore.dev>
References: <36224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36224/commits/cc2aa6f3589ed6f1e9d134ba9b38622b71103c3f
X-GitHub-Login: erosennin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                | 1 +
 pkgs/top-level/python-packages.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 642ecf0b6080..c4f8d6dcae40 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -226,6 +226,7 @@
   erictapen = "Justin Humm <justin.humm@posteo.de>";
   erikryb = "Erik Rybakken <erik.rybakken@math.ntnu.no>";
   ertes = "Ertugrul Söylemez <esz@posteo.de>";
+  erosennin = "Andrey Golovizin <ag@sologoc.com>";
   ethercrow = "Dmitry Ivanov <ethercrow@gmail.com>";
   etu = "Elis Hirwing <elis@hirwing.se>";
   exfalso = "Andras Slemmer <0slemi0@gmail.com>";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3e6f4fcdafc8..04ac8cecc463 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12433,6 +12433,7 @@ in {
       description = "A command-line tool to show the weather report by a given station ID";
       homepage = http://www.schwarzvogel.de/software/pymetar.html;
       license = licenses.gpl2;
+      maintainers = with maintainers; [ erosennin ];
     };
   };
 
