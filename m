From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubernetes-polaris: 10.2.6 -> 10.2.9
Date: Thu, 26 Nov 2026 01:57:12 +0000
Message-ID: <593392.patch.88bec954da4e@nixpkgs.nixlore.dev>
In-Reply-To: <593392@nixpkgs.nixlore.dev>
References: <593392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593392/commits/88bec954da4e4640071ab99f47d266b88af3e4ab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubernetes-polaris/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kubernetes-polaris/package.nix b/pkgs/by-name/ku/kubernetes-polaris/package.nix
index 25ed8a23c335..288bf0c2ea1d 100644
--- a/pkgs/by-name/ku/kubernetes-polaris/package.nix
+++ b/pkgs/by-name/ku/kubernetes-polaris/package.nix
@@ -8,16 +8,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "kubernetes-polaris";
-  version = "10.2.6";
+  version = "10.2.9";
 
   src = fetchFromGitHub {
     owner = "FairwindsOps";
     repo = "polaris";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-g605PV9oetJMaV3vo0h+Flh7WYZ+HFVPHC6i65L83BA=";
+    hash = "sha256-gBgbGYyw4TmJwy1yk/rRdWUoJtUpzzMUco0HVwRAdu0=";
   };
 
-  vendorHash = "sha256-8hdQolkLnmx2fcawXHuwFCHD8++B4QvydrLFVIuAYXc=";
+  vendorHash = "sha256-G7jErg1h3hBKkF1jwI4gRgdoKo3x8RWDhhiHxIbmFgg=";
 
   nativeBuildInputs = [ installShellFiles ];
 
