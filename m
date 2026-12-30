From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] genann: 1.1.1 -> 1.2.0
Date: Wed, 30 Dec 2026 14:34:03 +0000
Message-ID: <609456.patch.d2802cb0e901@nixpkgs.nixlore.dev>
In-Reply-To: <609456@nixpkgs.nixlore.dev>
References: <609456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609456/commits/d2802cb0e9011762b04cbf29fb4057c19fe17319
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/genann/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/genann/package.nix b/pkgs/by-name/ge/genann/package.nix
index 5c2ec0f338e2..2f39c08ff190 100644
--- a/pkgs/by-name/ge/genann/package.nix
+++ b/pkgs/by-name/ge/genann/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "genann";
-  version = "1.1.1";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "codeplea";
     repo = "genann";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-WZuJbCJZXjJE4X6pAcWvlDqHMw3bEdFIBbTvFJNXM04=";
+    sha256 = "sha256-HqlW/b2iE53AMsRhfBg4PnP6yLHjuoxsGqJothO92l8=";
   };
 
   dontBuild = true;
