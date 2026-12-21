From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] papeer: 0.9.1 -> 0.9.2
Date: Mon, 21 Dec 2026 19:50:34 +0000
Message-ID: <605676.patch.e2d5b10e58ff@nixpkgs.nixlore.dev>
In-Reply-To: <605676@nixpkgs.nixlore.dev>
References: <605676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605676/commits/e2d5b10e58ff829ef22e582c5f48b367f0d74261
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/papeer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/papeer/package.nix b/pkgs/by-name/pa/papeer/package.nix
index 1c8d6a51d186..b9997d3b9fbf 100644
--- a/pkgs/by-name/pa/papeer/package.nix
+++ b/pkgs/by-name/pa/papeer/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "papeer";
-  version = "0.9.1";
+  version = "0.9.2";
 
   src = fetchFromGitHub {
     owner = "lapwat";
     repo = "papeer";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ICiw45pRKlsO2nPlyf/YkFXBzgclwm3cSc5d9BzyT6U=";
+    hash = "sha256-tS21nrjgzwqQbbaoPl5fzGCjvuay5Hm2OgBLPqKGVlE=";
   };
 
-  vendorHash = "sha256-xlZWA87dRWU+dnmf4RqqkrIXVyI2Sg/odwPe7GQbgn8=";
+  vendorHash = "sha256-9IiJ3hdQgscYSkLcFBHlkDCftKq0w69XDsnt2Sref0w=";
 
   doCheck = false; # uses network
 
