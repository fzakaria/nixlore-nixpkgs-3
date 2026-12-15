From: "Henner Zeller" <h.zeller@acm.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] uhdm: 1.37 -> 2.3
Date: Tue, 15 Dec 2026 16:34:24 +0000
Message-ID: <602846.patch.2e3c419359c3@nixpkgs.nixlore.dev>
In-Reply-To: <602846@nixpkgs.nixlore.dev>
References: <602846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602846/commits/2e3c419359c324b21255ccf6c5e0136794575fdf
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uh/uhdm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/uh/uhdm/package.nix b/pkgs/by-name/uh/uhdm/package.nix
index 945bb0a9cc44..81b3fddbd471 100644
--- a/pkgs/by-name/uh/uhdm/package.nix
+++ b/pkgs/by-name/uh/uhdm/package.nix
@@ -11,13 +11,13 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "uhdm";
   # When updating this package, also consider updating surelog
-  version = "1.87";
+  version = "2.3";
 
   src = fetchFromGitHub {
     owner = "chipsalliance";
     repo = "UHDM";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kCCNe1elZoExc8OAtvRxwKODxCdNuVzjFQkEMntNjqI=";
+    hash = "sha256-B591zILHvxyBdzajeAQcxNmmX9g26UGNfTPC8El7uww=";
     fetchSubmodules = false; # we use all dependencies from nix
   };
 
