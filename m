From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lazyworktree: 1.52.0 -> 1.53.0
Date: Tue, 15 Dec 2026 18:05:50 +0000
Message-ID: <602888.patch.d5dcac2f99c1@nixpkgs.nixlore.dev>
In-Reply-To: <602888@nixpkgs.nixlore.dev>
References: <602888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602888/commits/d5dcac2f99c1b1ece7fcdd6d430cea564b057ae2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lazyworktree/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/lazyworktree/package.nix b/pkgs/by-name/la/lazyworktree/package.nix
index 8ab59f4244e1..4ccc9818a9d1 100644
--- a/pkgs/by-name/la/lazyworktree/package.nix
+++ b/pkgs/by-name/la/lazyworktree/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "lazyworktree";
-  version = "1.52.0";
+  version = "1.53.0";
 
   src = fetchFromGitHub {
     owner = "chmouel";
     repo = "lazyworktree";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JQaZgWSEiSFKl8UUSErBnyXezCk1rS4aB9ohtYDJVYs=";
+    hash = "sha256-KYyzWULGg9RLSvM3p1UUz01wGLHtDLEAAKY4LINV4w0=";
   };
 
-  vendorHash = "sha256-9VP6ZIzEm62Rpzt11X01Ni48aANo4NAHF4TCCpGyWN0=";
+  vendorHash = "sha256-BvXQh8Gf4ltuxSGuB4KueXmgPBAtCzck+X/klJoVO58=";
 
   nativeBuildInputs = [ installShellFiles ];
 
