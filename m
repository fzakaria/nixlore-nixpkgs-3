From: "Jerryx0709" <hujerryx77@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vinegar: update kombucha to 20261213220021
Date: Tue, 15 Dec 2026 17:44:15 +0000
Message-ID: <602877.patch.729f10454440@nixpkgs.nixlore.dev>
In-Reply-To: <602877@nixpkgs.nixlore.dev>
References: <602877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602877/commits/729f1045444093cb9ee202a959673672620006ac
X-GitHub-Login: Jerryx0709
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vinegar/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vinegar/package.nix b/pkgs/by-name/vi/vinegar/package.nix
index 1a892a2ec30e..4c4686cda0a5 100644
--- a/pkgs/by-name/vi/vinegar/package.nix
+++ b/pkgs/by-name/vi/vinegar/package.nix
@@ -32,8 +32,8 @@ let
     name = "kombucha";
     owner = "vinegarhq";
     repo = "kombucha";
-    tag = "20261129140919";
-    hash = "sha256-WviCKN1Ky5ycBXUS4lKGC2O3y2vVH0vifbDIqJwoORY=";
+    tag = "20261213220021";
+    hash = "sha256-jO62tbmR9p+3wJK7/Tbtnx5/Px/cn0u9Tf9hgjM9jDQ=";
     meta.license = lib.licenses.lgpl21Only;
   };
 
@@ -79,6 +79,8 @@ let
             "0012-winex11-Raise-hidden-windows-above-siblings-in-virtu.patch"
             "0013-winex11.drv-Use-the-Win32-move-loop-under-Xwayland.patch"
             "0014-winex11.drv-Don-t-let-the-WM-override-a-withdrawn-de.patch"
+            "0015-winex11.drv-Lock-the-cursor-under-Xwayland-when-it-s.patch"
+            "0016-wined3d-Detach-GL-contexts-from-destroyed-swapchains.patch"
           ];
       });
 in
