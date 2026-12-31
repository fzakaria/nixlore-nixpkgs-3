From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uhdm: 2.3 -> 2.4
Date: Thu, 31 Dec 2026 15:43:45 +0000
Message-ID: <609872.patch.f10961464da8@nixpkgs.nixlore.dev>
In-Reply-To: <609872@nixpkgs.nixlore.dev>
References: <609872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609872/commits/f10961464da8bf33e6b710ba5b479dd2f0e1212e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uh/uhdm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/uh/uhdm/package.nix b/pkgs/by-name/uh/uhdm/package.nix
index 81b3fddbd471..bb2a905cd102 100644
--- a/pkgs/by-name/uh/uhdm/package.nix
+++ b/pkgs/by-name/uh/uhdm/package.nix
@@ -11,13 +11,13 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "uhdm";
   # When updating this package, also consider updating surelog
-  version = "2.3";
+  version = "2.4";
 
   src = fetchFromGitHub {
     owner = "chipsalliance";
     repo = "UHDM";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-B591zILHvxyBdzajeAQcxNmmX9g26UGNfTPC8El7uww=";
+    hash = "sha256-PBT8/Lb29eGIazI99Jbj1o4qI7h/OPtIFiWSwS5FGL0=";
     fetchSubmodules = false; # we use all dependencies from nix
   };
 
