From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] kubectl-node-shell: 1.11.0 -> 1.12.0
Date: Sat, 19 Dec 2026 09:39:06 +0000
Message-ID: <604580.patch.4ceb505398a3@nixpkgs.nixlore.dev>
In-Reply-To: <604580@nixpkgs.nixlore.dev>
References: <604580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604580/commits/4ceb505398a3dcb1ec88132171e6ed0946f595f5
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubectl-node-shell/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ku/kubectl-node-shell/package.nix b/pkgs/by-name/ku/kubectl-node-shell/package.nix
index 81b9e6e5c897..49e06de60285 100644
--- a/pkgs/by-name/ku/kubectl-node-shell/package.nix
+++ b/pkgs/by-name/ku/kubectl-node-shell/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "kubectl-node-shell";
-  version = "1.11.0";
+  version = "1.12.0";
 
   src = fetchFromGitHub {
     owner = "kvaps";
     repo = "kubectl-node-shell";
     rev = "v${version}";
-    hash = "sha256-jLwnWp/XS4SOyf5v46DPy2Nc6LatF6AzNvHiGVNpsto=";
+    hash = "sha256-nfgg+8nbSh6oodvo+4VWl+z6eJRxEAIAD8QpMhQ8zho=";
   };
 
   strictDeps = true;
