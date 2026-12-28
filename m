From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] dep-tree: 0.23.4 -> 0.25.0
Date: Mon, 28 Dec 2026 00:54:52 +0000
Message-ID: <608285.patch.fd3ec7cd9aca@nixpkgs.nixlore.dev>
In-Reply-To: <608285@nixpkgs.nixlore.dev>
References: <608285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608285/commits/fd3ec7cd9aca13f487f103b88e603af64de2f848
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/dep-tree/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/dep-tree/package.nix b/pkgs/by-name/de/dep-tree/package.nix
index 0cc31f828d4c..f7ffc7143cc8 100644
--- a/pkgs/by-name/de/dep-tree/package.nix
+++ b/pkgs/by-name/de/dep-tree/package.nix
@@ -32,7 +32,7 @@ let
     };
   };
   pname = "dep-tree";
-  version = "0.23.4";
+  version = "0.25.0";
 in
 buildGoModule {
   inherit pname version;
@@ -41,10 +41,10 @@ buildGoModule {
     owner = "gabotechs";
     repo = "dep-tree";
     rev = "v${version}";
-    hash = "sha256-m+afcnwVvPrD+S7c/kfE8mqlD7kO+VPI6sSXCCjXWZM=";
+    hash = "sha256-LCzDnOiOoszdyJ+5fYqoF0lMU86887y+kkxKftzasrk=";
   };
 
-  vendorHash = "sha256-KoVOjZq+RrJ2gzLnANHPPtbEY1ztC0rIXWD9AXAxqMg=";
+  vendorHash = "sha256-i54NzJl8o614Gur9dCzkc+MxnIoY/oS0pRw/YuRLP94=";
 
   preCheck = ''
     substituteInPlace internal/tui/tui_test.go \
