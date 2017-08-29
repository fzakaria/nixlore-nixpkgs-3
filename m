From: "Andrew Cobb" <andrew.cobb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] kupfer: added cobbal as maintainer
Date: Tue, 29 Aug 2017 22:58:48 +0000
Message-ID: <28719.patch.8a0ad9d14635@nixpkgs.nixlore.dev>
In-Reply-To: <28719@nixpkgs.nixlore.dev>
References: <28719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28719/commits/8a0ad9d146355a3ed66c1e5ebce433c6158c0a06
X-GitHub-Login: cobbal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                       | 1 +
 pkgs/applications/misc/kupfer/default.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index fbdeff3c073b..0859fba7b1d5 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -113,6 +113,7 @@
   cleverca22 = "Michael Bishop <cleverca22@gmail.com>";
   cmcdragonkai = "Roger Qiu <roger.qiu@matrix.ai>";
   cmfwyp = "cmfwyp <cmfwyp@riseup.net>";
+  cobbal = "Andrew Cobb <andrew.cobb@gmail.com>";
   coconnor = "Corey O'Connor <coreyoconnor@gmail.com>";
   codsl = "codsl <codsl@riseup.net>";
   codyopel = "Cody Opel <codyopel@gmail.com>";
diff --git a/pkgs/applications/misc/kupfer/default.nix b/pkgs/applications/misc/kupfer/default.nix
index 00dec397f045..f3bb825cbf74 100644
--- a/pkgs/applications/misc/kupfer/default.nix
+++ b/pkgs/applications/misc/kupfer/default.nix
@@ -60,6 +60,7 @@ buildPythonApplication rec {
     description = "A smart, quick launcher";
     homepage    = "https://kupferlauncher.github.io/";
     license     = licenses.gpl3;
+    maintainers = with maintainers; [ cobbal ];
     platforms   = platforms.linux;
   };
 }
