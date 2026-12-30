From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubescape: 4.0.21 -> 4.0.23
Date: Wed, 30 Dec 2026 05:25:21 +0000
Message-ID: <609294.patch.cb24fcd6d553@nixpkgs.nixlore.dev>
In-Reply-To: <609294@nixpkgs.nixlore.dev>
References: <609294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609294/commits/cb24fcd6d5537c80089a588a8a25e61b05fdfc40
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubescape/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kubescape/package.nix b/pkgs/by-name/ku/kubescape/package.nix
index 74988d8f91bb..c303b6ce48d6 100644
--- a/pkgs/by-name/ku/kubescape/package.nix
+++ b/pkgs/by-name/ku/kubescape/package.nix
@@ -10,18 +10,18 @@
 
 buildGo127Module (finalAttrs: {
   pname = "kubescape";
-  version = "4.0.21";
+  version = "4.0.23";
 
   src = fetchFromGitHub {
     owner = "kubescape";
     repo = "kubescape";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HLfzif8c8S5gFKGMfDNarIMUCx69p1ELENjx0RrrFBE=";
+    hash = "sha256-+cZ0ae6v7FaeI06gNXUA/QIBlWqXkyZIDqQAmfkoV9Y=";
     fetchSubmodules = true;
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-QjZSOzHPMb6igAS9RgdM9+4zCI9Z/5cD3POLrY1lRQM=";
+  vendorHash = "sha256-hXXwdPZEUkgacM/HO+gSXG6Hc6CgMWOdZq8id7G8RR0=";
 
   subPackages = [ "." ];
 
