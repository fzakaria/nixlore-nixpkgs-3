From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eliza: 0-unstable-2026-11-30 -> 0-unstable-2026-12-21
Date: Wed, 30 Dec 2026 07:37:59 +0000
Message-ID: <609325.patch.d019f27bcfb5@nixpkgs.nixlore.dev>
In-Reply-To: <609325@nixpkgs.nixlore.dev>
References: <609325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609325/commits/d019f27bcfb5bbe840034a0d5d2cb5fa27e5e90d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/eliza/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/el/eliza/package.nix b/pkgs/by-name/el/eliza/package.nix
index 2d040b9ed33d..c7b218dc1c3d 100644
--- a/pkgs/by-name/el/eliza/package.nix
+++ b/pkgs/by-name/el/eliza/package.nix
@@ -7,12 +7,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "eliza";
-  version = "0-unstable-2026-11-30";
+  version = "0-unstable-2026-12-21";
   src = fetchFromGitHub {
     owner = "anthay";
     repo = "ELIZA";
-    rev = "8c8a4e96cf7d6159fef66d4ab37ded6a1755d778";
-    hash = "sha256-1i1uAMSolQSSzq0hwy/PJXaEkBOwFmXSPqpfvHi1S6g=";
+    rev = "63b63bab918cd06b776c8d65c617c318ad5ba71f";
+    hash = "sha256-yCcb8n5n9pMYJ19oTLcB+cr2SwCiD3QTYcbeTDhHvQs=";
   };
 
   doCheck = true;
