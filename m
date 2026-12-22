From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kage: 0.20.0 -> 0.20.2
Date: Tue, 22 Dec 2026 16:45:37 +0000
Message-ID: <606027.patch.bf2f0197567e@nixpkgs.nixlore.dev>
In-Reply-To: <606027@nixpkgs.nixlore.dev>
References: <606027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606027/commits/bf2f0197567e0b388114ad74522d687b40a4b1a1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222164537.OHns4V1Vc14IrLRkSAbvFcrTcaBKz2qPXSwvVNZpSik@z>

---
 pkgs/by-name/ka/kage/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ka/kage/package.nix b/pkgs/by-name/ka/kage/package.nix
index bc571aa84096..65751929c026 100644
--- a/pkgs/by-name/ka/kage/package.nix
+++ b/pkgs/by-name/ka/kage/package.nix
@@ -45,13 +45,13 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "kage";
-  version = "0.20.0";
+  version = "0.20.2";
 
   src = fetchFromGitHub {
     owner = "jim-ww";
     repo = "kage";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TPgKI/968IrwSSOOUSDgAX5JqS1G2LACItokXNdqiz4=";
+    hash = "sha256-Yexf1haSBZMBJ7jUNu8wuGXwzCykA8RzgQy4Bxv446k=";
   };
 
   vendorHash = "sha256-XZIz+lE2/2RlZ9L3ekjJb35RhXfxXyqezKvGuk74tMQ=";
