From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] helm-docs: 1.15.0 -> 1.16.1
Date: Fri, 11 Dec 2026 19:02:48 +0000
Message-ID: <600961.patch.b67ff645e905@nixpkgs.nixlore.dev>
In-Reply-To: <600961@nixpkgs.nixlore.dev>
References: <600961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600961/commits/b67ff645e905a660ffde0ad8a51b5d0cce04094c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/helm-docs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/he/helm-docs/package.nix b/pkgs/by-name/he/helm-docs/package.nix
index 03cbbf86dc71..b2c05831b2e6 100644
--- a/pkgs/by-name/he/helm-docs/package.nix
+++ b/pkgs/by-name/he/helm-docs/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "helm-docs";
-  version = "1.15.0";
+  version = "1.16.1";
 
   src = fetchFromGitHub {
     owner = "norwoodj";
     repo = "helm-docs";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-9xxUAkyY08WbeB6rzElpxlOOZayFwQzgr+ePs0YW80A=";
+    hash = "sha256-HDhR3I9z2SloFJqgDmclIpNjZFw+8Zh8lUqz6FVQ86s=";
   };
 
-  vendorHash = "sha256-jXRTovu2abQ/XLWVvdPWBhpyg1ipMNivM4THZEDGNhY=";
+  vendorHash = "sha256-g+VfhvGlo/WqLdPdyVfTEKtRcR38eXn14eQ0CrAwD2U=";
 
   subPackages = [ "cmd/helm-docs" ];
   ldflags = [
