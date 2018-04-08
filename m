From: "Masayuki Takeda" <mtakeda.enigsol@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] restrict platform
Date: Sun, 08 Apr 2018 08:20:44 +0000
Message-ID: <38607.patch.14c5d6b56760@nixpkgs.nixlore.dev>
In-Reply-To: <38607@nixpkgs.nixlore.dev>
References: <38607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38607/commits/14c5d6b56760e029b3f995732c11f1372b6f546e
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/sweep-visualizer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/sweep-visualizer/default.nix b/pkgs/tools/misc/sweep-visualizer/default.nix
index 0cdd01f852f3..b9a5ca7b9afc 100644
--- a/pkgs/tools/misc/sweep-visualizer/default.nix
+++ b/pkgs/tools/misc/sweep-visualizer/default.nix
@@ -54,7 +54,7 @@
       homepage = https://support.scanse.io/hc/en-us/articles/115006008948-Visualizer-Overview;
       description = "A minimal desktop application for interfacing with the Sweep device";
       license = licenses.proprietary;
-      platforms = platforms.linux;
+      platforms = [ "x86_64-linux" ];
       maintainers = [ mt-caret ];
     };
   }
