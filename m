From: "Masayuki Takeda" <mtakeda.enigsol@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fix license attribute
Date: Sun, 08 Apr 2018 08:20:46 +0000
Message-ID: <38607.patch.c280b35827da@nixpkgs.nixlore.dev>
In-Reply-To: <38607@nixpkgs.nixlore.dev>
References: <38607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38607/commits/c280b35827dac2f508c9439ac2dfd9936af61c4d
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/sweep-visualizer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/sweep-visualizer/default.nix b/pkgs/tools/misc/sweep-visualizer/default.nix
index 6abce7373a5a..c1f3fbea8e5c 100644
--- a/pkgs/tools/misc/sweep-visualizer/default.nix
+++ b/pkgs/tools/misc/sweep-visualizer/default.nix
@@ -53,7 +53,7 @@
     meta = with stdenv.lib; {
       homepage = https://support.scanse.io/hc/en-us/articles/115006008948-Visualizer-Overview;
       description = "A minimal desktop application for interfacing with the Sweep device";
-      license = licenses.proprietary;
+      license = licenses.unfree;
       platforms = [ "x86_64-linux" ];
       maintainers = with maintainers; [ mt-caret ];
     };
