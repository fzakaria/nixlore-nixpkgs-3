From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/81] tootik: 0.25.6 -> 0.25.9
Date: Sat, 26 Dec 2026 17:02:48 +0000
Message-ID: <607698.patch.4f512bc3f188@nixpkgs.nixlore.dev>
In-Reply-To: <607698@nixpkgs.nixlore.dev>
References: <607698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607698/commits/4f512bc3f188dc00009caffc6c6f6fe2381cb0b2
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tootik/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/tootik/package.nix b/pkgs/by-name/to/tootik/package.nix
index 214f1e70b2f9..3d856af53213 100644
--- a/pkgs/by-name/to/tootik/package.nix
+++ b/pkgs/by-name/to/tootik/package.nix
@@ -10,17 +10,17 @@
 
 buildGo127Module (finalAttrs: {
   pname = "tootik";
-  version = "0.25.6";
+  version = "0.25.9";
 
   src = fetchFromGitHub {
     owner = "dimkr";
     repo = "tootik";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oqpAW+FGuNTS+tazslvawSDG+GrVIapw+3A+TH0yRI8=";
+    hash = "sha256-o4goa+CX08RA/9dnVQ2vRqDhbV2n9DKblxxKMlECWQ4=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-twehiGKoLt0h2+TUzPDWbwpk5lZpgXG5SKq+xvLa3/o=";
+  vendorHash = "sha256-IclllnAtpjOLp/HYbDUfB3cbemlM6uz4ajpSgWmeU+w=";
 
   subPackages = [ "cmd/tootik" ];
 
