From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitea-actions-runner: 6.2.0 -> 6.2.1
Date: Wed, 16 Dec 2026 14:32:53 +0000
Message-ID: <603220.patch.45a07bb550ae@nixpkgs.nixlore.dev>
In-Reply-To: <603220@nixpkgs.nixlore.dev>
References: <603220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603220/commits/45a07bb550aef2739aa0853635cbb9ab57728618
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitea-actions-runner/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitea-actions-runner/package.nix b/pkgs/by-name/gi/gitea-actions-runner/package.nix
index fdc2a48c6037..16694323f602 100644
--- a/pkgs/by-name/gi/gitea-actions-runner/package.nix
+++ b/pkgs/by-name/gi/gitea-actions-runner/package.nix
@@ -10,17 +10,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "gitea-actions-runner";
-  version = "6.2.0";
+  version = "6.2.1";
 
   src = fetchFromGitea {
     domain = "gitea.com";
     owner = "gitea";
     repo = "runner";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-O6Fv2el7PFmxbJFpnstNMW1OrsF3lHH1vbTH+iKFzQ4=";
+    hash = "sha256-uUSr1cBFbY42ft7OpVz+lNUnwQumQYXBNHeBjMG8hD0=";
   };
 
-  vendorHash = "sha256-9UKHgTb11+UhJ2KzQWRIXaeEuJJGv5SY+fBcIcUMSkc=";
+  vendorHash = "sha256-CkWlFct1XpXqIOpA+Ccla1DshF6EvRcxLsqJDhTdsZg=";
 
   # Tests require network access (artifactcache tests try to determine outbound IP)
   doCheck = false;
