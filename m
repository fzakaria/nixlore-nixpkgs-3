From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tlsanalyzer: 0.4.1 -> 0.5.0
Date: Wed, 16 Dec 2026 19:03:10 +0000
Message-ID: <603348.patch.bd39ef45e103@nixpkgs.nixlore.dev>
In-Reply-To: <603348@nixpkgs.nixlore.dev>
References: <603348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603348/commits/bd39ef45e10323c71137d805aff7b38fa2130588
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tlsanalyzer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tl/tlsanalyzer/package.nix b/pkgs/by-name/tl/tlsanalyzer/package.nix
index 63fae41cbfc2..dc7000d1f227 100644
--- a/pkgs/by-name/tl/tlsanalyzer/package.nix
+++ b/pkgs/by-name/tl/tlsanalyzer/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "tlsanalyzer";
-  version = "0.4.1";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "csnp";
     repo = "tls-analyzer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qswwS4ZNWyda38zI+1+WYOk4XVuXIO76E2+NfcvUy7s=";
+    hash = "sha256-EjM8zSPhUhgJZTiA2biyMxVtYQ5VJzQQKXq2hydsfcA=";
   };
 
   vendorHash = "sha256-CPdAinTb3Yd7dPvDiTHrKk/xeJnO0aAYETWMkf34yWI=";
