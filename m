From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hugo: 0.170.1 -> 0.172.3
Date: Wed, 16 Dec 2026 03:41:50 +0000
Message-ID: <603042.patch.39015c0bffda@nixpkgs.nixlore.dev>
In-Reply-To: <603042@nixpkgs.nixlore.dev>
References: <603042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603042/commits/39015c0bffda74a306c044bb10047dea9e3e2bf6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hugo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hu/hugo/package.nix b/pkgs/by-name/hu/hugo/package.nix
index 0c722b8f7078..c6379cec7a70 100644
--- a/pkgs/by-name/hu/hugo/package.nix
+++ b/pkgs/by-name/hu/hugo/package.nix
@@ -11,16 +11,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "hugo";
-  version = "0.170.1";
+  version = "0.172.3";
 
   src = fetchFromGitHub {
     owner = "gohugoio";
     repo = "hugo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1zE/qVOWdLvxAFiRBLyTPVC/WQCmBNO+55aOO4m4Y0s=";
+    hash = "sha256-tKyqXPCzEjArbp1Lofyjt3plxhCVDvsqRcli4Sy+Dqk=";
   };
 
-  vendorHash = "sha256-/V+JOA9TioksRWouV34Shf2PWX0+t4D1qfAetUghkGg=";
+  vendorHash = "sha256-n7IQLHus14p6QHAnJ06wFYvDvw+Ktd7CJB4/lyrdOvk=";
 
   checkFlags =
     let
