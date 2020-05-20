From: "Christian Kampka" <christian@kampka.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] trilium: 0.42.6 -> 0.42.7
Date: Wed, 20 May 2020 08:55:42 +0000
Message-ID: <88263.patch.ce0b7f59e0d2@nixpkgs.nixlore.dev>
In-Reply-To: <88263@nixpkgs.nixlore.dev>
References: <88263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88263/commits/ce0b7f59e0d21bdf1f75f93b44bf00581fd0c820
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/trilium/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/office/trilium/default.nix b/pkgs/applications/office/trilium/default.nix
index 96ac32a34aea..f610d7d5f670 100644
--- a/pkgs/applications/office/trilium/default.nix
+++ b/pkgs/applications/office/trilium/default.nix
@@ -19,16 +19,16 @@ let
     maintainers = with maintainers; [ emmanuelrosa dtzWill kampka ];
   };
 
-  version = "0.42.6";
+  version = "0.42.7";
 
   desktopSource = {
     url = "https://github.com/zadam/trilium/releases/download/v${version}/trilium-linux-x64-${version}.tar.xz";
-    sha256 = "165xw6g64p5x5m19pvdd9jpd7vc2r7a8636571hj9wlq74zd37nb";
+    sha256 = "1g0539nakl6v9xr0cn47s8kzya60f4bsfw3hz1iy34r9mgn8pbnh";
   };
 
   serverSource = {
     url = "https://github.com/zadam/trilium/releases/download/v${version}/trilium-linux-x64-server-${version}.tar.xz";
-    sha256 = "16yxz5dmyc8lgbnz2zshslb8h879nwl3x7nv2axna91xz5ar1w0k";
+    sha256 = "1753m6cn9fxia7xnhfc3a65bb6wal7380gvk1mh7xyqrkqa03i7g";
   };
 
 in {
