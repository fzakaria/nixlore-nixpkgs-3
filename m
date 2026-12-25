From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.google-drive-ocamlfuse: 0.9.0 -> 0.9.2
Date: Fri, 25 Dec 2026 01:19:49 +0000
Message-ID: <607100.patch.063ac24816d6@nixpkgs.nixlore.dev>
In-Reply-To: <607100@nixpkgs.nixlore.dev>
References: <607100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607100/commits/063ac24816d6f40132e82b69f8b49ceeec930209
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225011949.OaWThrb5H8UIbRKfOIC6NZWJGH5GDSCAjO3xTPc2cgI@z>

---
 .../networking/google-drive-ocamlfuse/default.nix             | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/google-drive-ocamlfuse/default.nix b/pkgs/applications/networking/google-drive-ocamlfuse/default.nix
index 19c305a9dd2e..5cc3d09bc870 100644
--- a/pkgs/applications/networking/google-drive-ocamlfuse/default.nix
+++ b/pkgs/applications/networking/google-drive-ocamlfuse/default.nix
@@ -14,7 +14,7 @@
 
 buildDunePackage (finalAttrs: {
   pname = "google-drive-ocamlfuse";
-  version = "0.9.0";
+  version = "0.9.2";
 
   minimalOCamlVersion = "4.13";
 
@@ -22,7 +22,7 @@ buildDunePackage (finalAttrs: {
     owner = "astrada";
     repo = "google-drive-ocamlfuse";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nTZdE9F6ufQ/O/Ck6fzoK65uZ0ylMR6HkwKsBNRDjMs=";
+    hash = "sha256-fi+9ygRP+FXcvaIDqe0OTIG/tAnmJxGPTiH70Q3oVjA=";
   };
 
   doCheck = lib.versionAtLeast ocaml.version "4.14";
