From: "Marcin Janczyk" <m@dragonvr.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keepass-keefox: add myself as a maintainer
Date: Sun, 18 Dec 2016 18:26:19 +0000
Message-ID: <21264.patch.bc6e9af7fa02@nixpkgs.nixlore.dev>
In-Reply-To: <21264@nixpkgs.nixlore.dev>
References: <21264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21264/commits/bc6e9af7fa02e30d2ea0a4f353b1f9763034375c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                                       | 1 +
 pkgs/applications/misc/keepass-plugins/keefox/default.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index a1a61f97e299..4144d5f019f7 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -293,6 +293,7 @@
   mingchuan = "Ming Chuan <ming@culpring.com>";
   mirdhyn = "Merlin Gaillard <mirdhyn@gmail.com>";
   mirrexagon = "Andrew Abbott <mirrexagon@mirrexagon.com>";
+  mjanczyk = "Marcin Janczyk <m@dragonvr.pl>";
   mlieberman85 = "Michael Lieberman <mlieberman85@gmail.com>";
   modulistic = "Pablo Costa <modulistic@gmail.com>";
   mog = "Matthew O'Gorman <mog-lists@rldn.net>";
diff --git a/pkgs/applications/misc/keepass-plugins/keefox/default.nix b/pkgs/applications/misc/keepass-plugins/keefox/default.nix
index 72836c17c86a..0215c5a71c2f 100644
--- a/pkgs/applications/misc/keepass-plugins/keefox/default.nix
+++ b/pkgs/applications/misc/keepass-plugins/keefox/default.nix
@@ -14,6 +14,7 @@ let
       homepage    = http://keefox.org;
       platforms   = with stdenv.lib.platforms; linux;
       license     = stdenv.lib.licenses.gpl2;
+      maintainers = [ stdenv.lib.maintainers.mjanczyk ];
     };
 
     buildInputs = [ unzip ];
