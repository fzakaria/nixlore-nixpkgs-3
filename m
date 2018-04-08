From: "Masayuki Takeda" <mtakeda.enigsol@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fix maintainers
Date: Sun, 08 Apr 2018 08:20:45 +0000
Message-ID: <38607.patch.3e4954efab2a@nixpkgs.nixlore.dev>
In-Reply-To: <38607@nixpkgs.nixlore.dev>
References: <38607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38607/commits/3e4954efab2a104b26cccfbc2a787b19dcdfe44a
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/sweep-visualizer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/sweep-visualizer/default.nix b/pkgs/tools/misc/sweep-visualizer/default.nix
index b9a5ca7b9afc..6abce7373a5a 100644
--- a/pkgs/tools/misc/sweep-visualizer/default.nix
+++ b/pkgs/tools/misc/sweep-visualizer/default.nix
@@ -55,6 +55,6 @@
       description = "A minimal desktop application for interfacing with the Sweep device";
       license = licenses.proprietary;
       platforms = [ "x86_64-linux" ];
-      maintainers = [ mt-caret ];
+      maintainers = with maintainers; [ mt-caret ];
     };
   }
