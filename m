From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grype: 0.123.0 -> 0.124.0
Date: Tue, 29 Dec 2026 20:13:13 +0000
Message-ID: <609090.patch.ab09c2f43165@nixpkgs.nixlore.dev>
In-Reply-To: <609090@nixpkgs.nixlore.dev>
References: <609090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609090/commits/ab09c2f431654cec5fb2cf5845de3c760d3ff5d1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grype/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/grype/package.nix b/pkgs/by-name/gr/grype/package.nix
index c0126c983ee4..11060686af25 100644
--- a/pkgs/by-name/gr/grype/package.nix
+++ b/pkgs/by-name/gr/grype/package.nix
@@ -12,7 +12,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "grype";
-  version = "0.123.0";
+  version = "0.124.0";
 
   __darwinAllowLocalNetworking = true;
 
@@ -20,7 +20,7 @@ buildGoModule (finalAttrs: {
     owner = "anchore";
     repo = "grype";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iU3PPYJHckE+7cSdupZMQcJ8PjHwyot4olNhzvuqrBw=";
+    hash = "sha256-gWLPzVTne1rJXv4I3cniJ70zAh5xk7f4VzCfhkpSBGM=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
