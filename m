From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] logdy: 0.20.2 -> 0.24.0
Date: Fri, 01 Jan 2027 21:13:10 +0000
Message-ID: <610296.patch.e1eba17c206a@nixpkgs.nixlore.dev>
In-Reply-To: <610296@nixpkgs.nixlore.dev>
References: <610296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610296/commits/e1eba17c206ae8e7ba7af02cad47e15ec7d9f049
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/logdy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lo/logdy/package.nix b/pkgs/by-name/lo/logdy/package.nix
index c83eece7544f..f66f165c3054 100644
--- a/pkgs/by-name/lo/logdy/package.nix
+++ b/pkgs/by-name/lo/logdy/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "logdy";
-  version = "0.20.2";
+  version = "0.24.0";
 
   src = fetchFromGitHub {
     owner = "logdyhq";
     repo = "logdy-core";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-g8FelHr3bDdDYKuLYRDpGsoEP/l1EGUsisZ0HXJWf1E=";
+    hash = "sha256-z0AUEm3uX4C5BSUTHKWzdmFdoLX1KmcbRNzn01Cs00M=";
   };
 
-  vendorHash = "sha256-S9YPUCQUzh/zffA5EySthMl1aATJl+IehWTlwJfUoRs=";
+  vendorHash = "sha256-/2DtcmYrAQl9sjsu33vtNlkFUmJrYjmrkXl2hzmcxK4=";
 
   ldflags = [
     "-X 'main.Version=${finalAttrs.version}'"
