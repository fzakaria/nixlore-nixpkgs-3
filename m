From: "Vincent Demeester" <vincent@sbr.pm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kustomize: 2.0.1 -> 2.0.3
Date: Wed, 06 Mar 2019 10:36:30 +0000
Message-ID: <56944.patch.8d14f477da3f@nixpkgs.nixlore.dev>
In-Reply-To: <56944@nixpkgs.nixlore.dev>
References: <56944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56944/commits/8d14f477da3f10dde999196719f31c84854fa778
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Vincent Demeester <vincent@sbr.pm>
---
 pkgs/development/tools/kustomize/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/kustomize/default.nix b/pkgs/development/tools/kustomize/default.nix
index 2b2930a61b43..49cea5e8ac81 100644
--- a/pkgs/development/tools/kustomize/default.nix
+++ b/pkgs/development/tools/kustomize/default.nix
@@ -2,9 +2,9 @@
 
 buildGoPackage rec {
   name = "kustomize-${version}";
-  version = "2.0.1";
-  # rev is the 2.0.1 commit, mainly for kustomize version command output
-  rev = "ce7e5ee2c30cc5856fea01fe423cf167f2a2d0c3";
+  version = "2.0.3";
+  # rev is the 2.0.3 commit, mainly for kustomize version command output
+  rev = "a6f65144121d1955266b0cd836ce954c04122dc8";
 
   goPackagePath = "sigs.k8s.io/kustomize";
 
@@ -16,7 +16,7 @@ buildGoPackage rec {
   '';
 
   src = fetchFromGitHub {
-    sha256 = "1ljllx2gd329lnq6mdsgh8zzr517ji80b0j21pgr23y0xmd43ijf";
+    sha256 = "1dfkpx9rllj1bzm5f52bx404kdds3zx1h38yqri9ha3p3pcb1bbb";
     rev = "v${version}";
     repo = "kustomize";
     owner = "kubernetes-sigs";
