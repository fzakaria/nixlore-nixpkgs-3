From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unpoller: 5.6.3 -> 5.14.2
Date: Sun, 01 Nov 2026 18:15:48 +0000
Message-ID: <581869.patch.6459bc363429@nixpkgs.nixlore.dev>
In-Reply-To: <581869@nixpkgs.nixlore.dev>
References: <581869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581869/commits/6459bc363429868c596653e4dd4214bca565632c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unpoller/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/un/unpoller/package.nix b/pkgs/by-name/un/unpoller/package.nix
index cd1179bb9fea..c71251020a64 100644
--- a/pkgs/by-name/un/unpoller/package.nix
+++ b/pkgs/by-name/un/unpoller/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "unpoller";
-  version = "5.6.3";
+  version = "5.14.2";
 
   src = fetchFromGitHub {
     owner = "unpoller";
     repo = "unpoller";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-2/cRA/W+5L2l7IcpjagbxBjx+yNulMk4QhQYV9Pv0mU=";
+    hash = "sha256-LclbowRvSDTuIHJDUGtJBF48Cf/GyHsWHy+3gfZiHzU=";
   };
 
-  vendorHash = "sha256-9B6Lhi7jWn5u2Iig3c49ky8kYaNlFiefIVwYdnOEsIo=";
+  vendorHash = "sha256-HJpoCUI3auGrs2suw/n6gtyprT9DfFdM6gsfXfLcQag=";
 
   ldflags = [
     "-w"
