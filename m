From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nerdctl: 2.4.4 -> 2.4.5
Date: Thu, 24 Dec 2026 00:06:00 +0000
Message-ID: <606711.patch.9c0885cb39d6@nixpkgs.nixlore.dev>
In-Reply-To: <606711@nixpkgs.nixlore.dev>
References: <606711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606711/commits/9c0885cb39d68f73c6b8602be2dd46067a99a506
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nerdctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/nerdctl/package.nix b/pkgs/by-name/ne/nerdctl/package.nix
index fc07f63cc5ed..767db842671f 100644
--- a/pkgs/by-name/ne/nerdctl/package.nix
+++ b/pkgs/by-name/ne/nerdctl/package.nix
@@ -14,16 +14,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "nerdctl";
-  version = "2.4.4";
+  version = "2.4.5";
 
   src = fetchFromGitHub {
     owner = "containerd";
     repo = "nerdctl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bAvmCmivEcl6z+DnkP1wGinwnXyMRVwXRlnuyP22VBQ=";
+    hash = "sha256-xgwXl4hzJ6eqafGKB7ecfxLBjT6SLIoraSuyHKMCShs=";
   };
 
-  vendorHash = "sha256-/SgD1FcI5an9sDv5QYQId28d6JihoDBhaQzUq7HMFhg=";
+  vendorHash = "sha256-ORGWw2fe07v/6Znew8g1b32Bojzq/PZddxkjkA9eCU8=";
 
   nativeBuildInputs = [
     makeWrapper
