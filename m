From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nerdctl: 2.4.3 -> 2.4.4
Date: Fri, 18 Dec 2026 09:03:11 +0000
Message-ID: <604110.patch.431c41de96cd@nixpkgs.nixlore.dev>
In-Reply-To: <604110@nixpkgs.nixlore.dev>
References: <604110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604110/commits/431c41de96cde139e05e6fb982b3918882f74fce
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/containerd/nerdctl/compare/v2.4.3...v2.4.4

Changelog: https://github.com/containerd/nerdctl/releases/tag/v2.4.4
---
 pkgs/by-name/ne/nerdctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/nerdctl/package.nix b/pkgs/by-name/ne/nerdctl/package.nix
index 9456f5a93ca9..fc07f63cc5ed 100644
--- a/pkgs/by-name/ne/nerdctl/package.nix
+++ b/pkgs/by-name/ne/nerdctl/package.nix
@@ -14,16 +14,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "nerdctl";
-  version = "2.4.3";
+  version = "2.4.4";
 
   src = fetchFromGitHub {
     owner = "containerd";
     repo = "nerdctl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6u1sBPBSrPTxuFxga2rrtXXF01RgRxL+wBBDhkxuKmA=";
+    hash = "sha256-bAvmCmivEcl6z+DnkP1wGinwnXyMRVwXRlnuyP22VBQ=";
   };
 
-  vendorHash = "sha256-qFZ7r8vnl0DTTlUj8LcD5ulRGSd4nE0vjjqimoX09m4=";
+  vendorHash = "sha256-/SgD1FcI5an9sDv5QYQId28d6JihoDBhaQzUq7HMFhg=";
 
   nativeBuildInputs = [
     makeWrapper
