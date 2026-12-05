From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] holos: 0.106.0 -> 0.108.2
Date: Sat, 05 Dec 2026 14:37:44 +0000
Message-ID: <597952.patch.ad30f6ea761d@nixpkgs.nixlore.dev>
In-Reply-To: <597952@nixpkgs.nixlore.dev>
References: <597952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597952/commits/ad30f6ea761de474521031d5d95046f437400090
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/holos/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ho/holos/package.nix b/pkgs/by-name/ho/holos/package.nix
index b18249cc3174..5e6191f37f3b 100644
--- a/pkgs/by-name/ho/holos/package.nix
+++ b/pkgs/by-name/ho/holos/package.nix
@@ -10,16 +10,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "holos";
-  version = "0.106.0";
+  version = "0.108.2";
 
   src = fetchFromGitHub {
     owner = "holos-run";
     repo = "holos";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-IDIqSlHzmX0rdO3frDx5S+x18OJoJKMicQPx2exIMP8=";
+    hash = "sha256-hHzU1h+XnRsTewwn1HDgNrqSlTnW/ZUMrQ+4LJ37bx4=";
   };
 
-  vendorHash = "sha256-Ev8DuecVz/FVpOBk53ddF6aCRkLt7i6O4D/UU0iumHs=";
+  vendorHash = "sha256-wNyxksN0B8RTWCBfSytmProWbPA9aRmXL1xn6ZIwf5s=";
 
   ldflags = [
     "-w"
