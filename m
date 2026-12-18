From: "Wolfgang Meier" <womeier@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] rocqPackages.CertiRocq: include the CompCert 3.18 proof fixes
Date: Fri, 18 Dec 2026 10:28:00 +0000
Message-ID: <604141.patch.f4ce25ab18bf@nixpkgs.nixlore.dev>
In-Reply-To: <604141@nixpkgs.nixlore.dev>
References: <604141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604141/commits/f4ce25ab18bf8caf9fa0fd286eea11a79559b69a
X-GitHub-Login: womeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218102800.w0QtoCDxqUxIPw_sY1k0w2vlB7FQg3c5nSZQd2xvAxA@z>

---
 pkgs/development/rocq-modules/CertiRocq/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/rocq-modules/CertiRocq/default.nix b/pkgs/development/rocq-modules/CertiRocq/default.nix
index 5ebb57507bf4..47b62d4d7dbb 100644
--- a/pkgs/development/rocq-modules/CertiRocq/default.nix
+++ b/pkgs/development/rocq-modules/CertiRocq/default.nix
@@ -39,10 +39,10 @@ let
       null;
 
   release."unstable-2026-12-18" = {
-    # Use the split-package fix until it lands upstream.
+    # Combine CertiRocq/certirocq#310 (split packages) and #314 (CompCert 3.18).
     owner = "womeier";
-    rev = "1fd74160552f33f09f05815071715b356179e84f";
-    hash = "sha256-TXv1XzgLVFV1b2LBTmtFHz4QA8fVe96o/eO6KsmQu3c=";
+    rev = "82b2f08ca89b9da44a8ef316b8e62a085fe10380";
+    hash = "sha256-oNdxkCOipfRy4gTsWT5Ij1xm3Ykr641Q/Wcgenigy00=";
   };
   releaseRev = v: "v${v}";
 
