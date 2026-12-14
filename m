From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cocoon: 0.15.1 -> 0.16.0
Date: Mon, 14 Dec 2026 21:10:06 +0000
Message-ID: <602488.patch.19aefdfbc363@nixpkgs.nixlore.dev>
In-Reply-To: <602488@nixpkgs.nixlore.dev>
References: <602488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602488/commits/19aefdfbc3638d271d94c77ba4098cf9b61a514c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cocoon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/cocoon/package.nix b/pkgs/by-name/co/cocoon/package.nix
index 622ea42cadbf..4518270752c4 100644
--- a/pkgs/by-name/co/cocoon/package.nix
+++ b/pkgs/by-name/co/cocoon/package.nix
@@ -8,13 +8,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "cocoon";
-  version = "0.15.1";
+  version = "0.16.0";
 
   src = fetchFromGitHub {
     owner = "haileyok";
     repo = "cocoon";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lpfD0JnMdnygs8NRHfGuWbA2e5ywoAXiIcZUvZExu+k=";
+    hash = "sha256-eIPrh8XPcr1tISmeYAgTMEHld25rDeIWuPL4ujXANkg=";
   };
 
   ldflags = [
