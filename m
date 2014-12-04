From: "Erik Timan" <dev@timan.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add olcai to maintainers
Date: Thu, 04 Dec 2014 08:04:46 +0000
Message-ID: <5218.patch.c0e7497484c2@nixpkgs.nixlore.dev>
In-Reply-To: <5218@nixpkgs.nixlore.dev>
References: <5218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5218/commits/c0e7497484c27f73854739f50b4b1df6b779dff6
X-GitHub-Login: olcai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Takes maintainership of pythonPackages.icalendar as well
---
 lib/maintainers.nix                | 1 +
 pkgs/top-level/python-packages.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 7ff3a25b3df5..aa690e8d1100 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -115,6 +115,7 @@
   nslqqq = "Nikita Mikhailov <nslqqq@gmail.com>";
   ocharles = "Oliver Charles <ollie@ocharles.org.uk>";
   offline = "Jaka Hudoklin <jakahudoklin@gmail.com>";
+  olcai = "Erik Timan <dev@timan.info>";
   orbitz = "Malcolm Matalka <mmatalka@gmail.com>";
   page = "Carles Pagès <page@cubata.homelinux.net>";
   pashev = "Igor Pashev <pashev.igor@gmail.com>";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9140712d2c52..802f316d0260 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4688,6 +4688,7 @@ let
       description = "A parser/generator of iCalendar files";
       homepage = "http://icalendar.readthedocs.org/";
       license = licenses.bsd2;
+      maintainers = [ maintainers.olcai ];
     };
   };
 
