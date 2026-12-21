From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] kubectl-gadget: 0.58.1 -> 0.59.1
Date: Mon, 21 Dec 2026 21:34:05 +0000
Message-ID: <605724.patch.9c98a046bb44@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/9c98a046bb4487c52363c82393b7d10123025337
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubectl-gadget/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kubectl-gadget/package.nix b/pkgs/by-name/ku/kubectl-gadget/package.nix
index 18cf64ce00a5..bc8eece855b4 100644
--- a/pkgs/by-name/ku/kubectl-gadget/package.nix
+++ b/pkgs/by-name/ku/kubectl-gadget/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "kubectl-gadget";
-  version = "0.58.1";
+  version = "0.59.1";
 
   src = fetchFromGitHub {
     owner = "inspektor-gadget";
     repo = "inspektor-gadget";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2o0IHE6M8l5J20SfULP2v8g32zvFUdaJtfJsi71vMEM=";
+    hash = "sha256-jbUkVrrBCnYjeGtPpwBUMcacVs34RIYJR3SleOYD9WI=";
   };
 
-  vendorHash = "sha256-9Hoi8GSeoLvSmoH5uRU1KpWlrL0OpDBK/rj6M8b5v8Y=";
+  vendorHash = "sha256-rg0h29aT6A2nkB7W6A3/UAKM3BAZeKFNXLIiTjLD8Pc=";
 
   env.CGO_ENABLED = 0;
 
