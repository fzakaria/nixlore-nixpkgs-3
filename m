From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] comigo: 1.4.0 -> 1.4.1
Date: Sat, 26 Dec 2026 00:27:36 +0000
Message-ID: <607455.patch.44faa80e7d10@nixpkgs.nixlore.dev>
In-Reply-To: <607455@nixpkgs.nixlore.dev>
References: <607455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607455/commits/44faa80e7d10d41d408183b4601c7285aad2690c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/comigo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/comigo/package.nix b/pkgs/by-name/co/comigo/package.nix
index dfec60ed16c2..e8ae4d060046 100644
--- a/pkgs/by-name/co/comigo/package.nix
+++ b/pkgs/by-name/co/comigo/package.nix
@@ -6,16 +6,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "comigo";
-  version = "1.4.0";
+  version = "1.4.1";
 
   src = fetchFromGitHub {
     owner = "yumenaka";
     repo = "comigo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HxrK8+EkFpEejoKEmkqhZvREyUxn9t8twvxxHdTKgZU=";
+    hash = "sha256-ZtTmDB64udCRTLnZR0ASpdoRGvLPn52kgf4tqt7j/Ns=";
   };
 
-  vendorHash = "sha256-JGNZnetNLjSiTUfJWzdnpL3kKVW7l0sLJuwL9gAPEU4=";
+  vendorHash = "sha256-uMMUVvruGGZJmfsV52d3uBgCVBFw+rqK9VlQ3/ZNoJQ=";
 
   subPackages = [ "." ];
 
