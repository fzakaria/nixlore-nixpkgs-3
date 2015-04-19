From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] pkgs/top-level/release.nix: haskell-ng --> haskell
Date: Sun, 19 Apr 2015 17:01:03 +0000
Message-ID: <7465.patch.c0f0a209619a@nixpkgs.nixlore.dev>
In-Reply-To: <7465@nixpkgs.nixlore.dev>
References: <7465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7465/commits/c0f0a209619a65d1c9e3848336fa201f65329c1b
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index 361b9ab6cc32..b2f1fb152624 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -213,7 +213,7 @@ let
         gnome_vfs = linux;
       };
 
-      haskell-ng.compiler = packagePlatforms pkgs.haskell-ng.compiler;
+      haskell.compiler = packagePlatforms pkgs.haskell-ng.compiler;
 
       strategoPackages = {
         sdf = linux;
