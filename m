From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ergochat: 2.19.1 -> 2.19.2
Date: Mon, 28 Dec 2026 20:02:12 +0000
Message-ID: <608638.patch.5b9cb741fff2@nixpkgs.nixlore.dev>
In-Reply-To: <608638@nixpkgs.nixlore.dev>
References: <608638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608638/commits/5b9cb741fff29a6f91fd7c59b1dcf8185a1eeb39
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 67727e46645ef2173277b03961a3ef22c72c17eb)
---
 pkgs/by-name/er/ergochat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/er/ergochat/package.nix b/pkgs/by-name/er/ergochat/package.nix
index 8586579a58d5..cdd09bd44fa6 100644
--- a/pkgs/by-name/er/ergochat/package.nix
+++ b/pkgs/by-name/er/ergochat/package.nix
@@ -11,13 +11,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "ergo";
-  version = "2.19.1";
+  version = "2.19.2";
 
   src = fetchFromGitHub {
     owner = "ergochat";
     repo = "ergo";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-yzGLOpECalSOv1zBpVkyDlHGaHSsQNsAoNa2jgLpsgM=";
+    sha256 = "sha256-sm90NRqSWGxDuvS6prW+/p+qaNuxpnZFTS6e0jRRGio=";
   };
 
   tags = [
