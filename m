From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-musicfox: 5.3.2 -> 5.4.0
Date: Wed, 23 Dec 2026 09:42:53 +0000
Message-ID: <606331.patch.e17174abd061@nixpkgs.nixlore.dev>
In-Reply-To: <606331@nixpkgs.nixlore.dev>
References: <606331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606331/commits/e17174abd061b27bbc1732785a5673668c98ce75
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-musicfox/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/go-musicfox/package.nix b/pkgs/by-name/go/go-musicfox/package.nix
index 227006f5c8b0..7ac12092a432 100644
--- a/pkgs/by-name/go/go-musicfox/package.nix
+++ b/pkgs/by-name/go/go-musicfox/package.nix
@@ -11,13 +11,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "go-musicfox";
-  version = "5.3.2";
+  version = "5.4.0";
 
   src = fetchFromGitHub {
     owner = "go-musicfox";
     repo = "go-musicfox";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-84LsnQd9SSXCV9dHJYJ8KutLJLmVi/a2/BkObNDexnw=";
+    hash = "sha256-LF2una3p/cxcB+hQ99uKY/km6HUyWP9pk1gFZR/8l3k=";
   };
 
   deleteVendor = true;
