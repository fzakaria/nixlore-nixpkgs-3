From: "Florian Friesdorf" <flo@chaoflow.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/38] release-python: remove two non-existing attrs
Date: Fri, 11 Jan 2013 12:44:46 +0000
Message-ID: <258.patch.1b110436bf22@nixpkgs.nixlore.dev>
In-Reply-To: <258@nixpkgs.nixlore.dev>
References: <258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258/commits/1b110436bf221eebaa98a5993599878973b2d26a
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-python.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/release-python.nix b/pkgs/top-level/release-python.nix
index ea3c2821dcda..587ea72ddb08 100644
--- a/pkgs/top-level/release-python.nix
+++ b/pkgs/top-level/release-python.nix
@@ -645,7 +645,6 @@ with (import ./release-lib.nix);
     wxc = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
     wxcore = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
     X11 = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
-    X11_1_5_0_1 = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
     X11Xft = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
     xmobar = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
     xmonad = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
@@ -1182,7 +1181,6 @@ with (import ./release-lib.nix);
   mrxvt = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
   msilbc = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
   mtdutils = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
-  mu0 = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
   multipath_tools = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
   multisync = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
   mumble = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
