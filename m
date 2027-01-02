From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lark-cli: 1.0.101 -> 1.0.102
Date: Sat, 02 Jan 2027 07:37:49 +0000
Message-ID: <610472.patch.9a21cc6f54d9@nixpkgs.nixlore.dev>
In-Reply-To: <610472@nixpkgs.nixlore.dev>
References: <610472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610472/commits/9a21cc6f54d9555e268d7ce9180d6fd887637a2b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lark-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/lark-cli/package.nix b/pkgs/by-name/la/lark-cli/package.nix
index b1085dee2e77..f8d0df4722be 100644
--- a/pkgs/by-name/la/lark-cli/package.nix
+++ b/pkgs/by-name/la/lark-cli/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "lark-cli";
-  version = "1.0.101";
+  version = "1.0.102";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ buildGoModule (finalAttrs: {
     owner = "larksuite";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YsE+l4VKteNZMdx7pblW1itqqrY5M0cZJxvxXg4J0tg=";
+    hash = "sha256-jad6xw7am8Ouommn9sN35kpasl03ZyGYXRmnqJE4K8M=";
   };
 
-  vendorHash = "sha256-5ecTHuvSeSUVVC3hI/nzZsRFjl7ppgTY3NHuHB4pojA=";
+  vendorHash = "sha256-6VdUihUOhGH9zjLundtjj7TWVsKU4rvNVJZXL6R7YTU=";
 
   subPackages = [ "." ];
 
