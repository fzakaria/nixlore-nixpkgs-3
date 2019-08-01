From: "Atkins" <atkins@fstk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kustomize: 3.0.0 -> 3.1.0
Date: Thu, 01 Aug 2019 19:36:19 +0000
Message-ID: <65746.patch.2fb5993fe77a@nixpkgs.nixlore.dev>
In-Reply-To: <65746@nixpkgs.nixlore.dev>
References: <65746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65746/commits/2fb5993fe77ae07c9c2929dd40024634528cbc84
X-GitHub-Login: AtkinsChang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/kustomize/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/kustomize/default.nix b/pkgs/development/tools/kustomize/default.nix
index 17147ef7c973..3f1bf29773ba 100644
--- a/pkgs/development/tools/kustomize/default.nix
+++ b/pkgs/development/tools/kustomize/default.nix
@@ -2,9 +2,9 @@
 
 buildGoModule rec {
   name = "kustomize-${version}";
-  version = "3.0.0";
-  # rev is the 3.0.0 commit, mainly for kustomize version command output
-  rev = "e0bac6ad192f33d993f11206e24f6cda1d04c4ec";
+  version = "3.1.0";
+  # rev is the 3.1.0 commit, mainly for kustomize version command output
+  rev = "95f3303493fdea243ae83b767978092396169baf";
 
   goPackagePath = "sigs.k8s.io/kustomize";
   subPackages = [ "cmd/kustomize" ];
@@ -17,7 +17,7 @@ buildGoModule rec {
   '';
 
   src = fetchFromGitHub {
-    sha256 = "1ywppn97gfgrwlq1nrj4kdvrdanq5ahqaa636ynyp9yiv9ibziq6";
+    sha256 = "0kigcirkjvnj3xi1p28p9yp3s0lff24q5qcvf8ahjwvpbwka14sh";
     rev = "v${version}";
     repo = "kustomize";
     owner = "kubernetes-sigs";
