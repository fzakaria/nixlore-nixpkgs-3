From: "Florian Friesdorf" <flo@chaoflow.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/38] remove some packages also broken in master
Date: Fri, 11 Jan 2013 12:44:53 +0000
Message-ID: <258.patch.9a41e3630a71@nixpkgs.nixlore.dev>
In-Reply-To: <258@nixpkgs.nixlore.dev>
References: <258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258/commits/9a41e3630a71773787002368f69ecef7fa28fb64
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-python.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/top-level/release-python.nix b/pkgs/top-level/release-python.nix
index 7374ede263a8..e21b4fa59643 100644
--- a/pkgs/top-level/release-python.nix
+++ b/pkgs/top-level/release-python.nix
@@ -62,7 +62,6 @@ in
   apparmor = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
   aqbanking = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
   arb = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
-  ardour = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
   ardour3 = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
   arora = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
   asc = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
@@ -141,9 +140,7 @@ in
   castle_combat = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
   cbrowser = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
   cc1394 = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
-  ccid = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
   cdrdao = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
-  centerim = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
   cflow = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
   cgal = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
   cgui = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
@@ -184,7 +181,6 @@ in
   consolekit = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
   construo = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
   construoBase = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
-  content = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
   coq = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
   coq_8_3 = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
   coriander = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
@@ -1742,7 +1738,6 @@ in
   virtmanager = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
   virtualgl = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
   virtviewer = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
-  VisualBoyAdvance = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
   vite = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
   vkeybd = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
   vlc = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
