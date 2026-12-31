From: "Joshua Peek" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitea-cli: 2.1.0 -> 2.3.0
Date: Thu, 31 Dec 2026 04:01:49 +0000
Message-ID: <609705.patch.97dfa9b71209@nixpkgs.nixlore.dev>
In-Reply-To: <609705@nixpkgs.nixlore.dev>
References: <609705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609705/commits/97dfa9b7120968ad3a2f6bd450e878037297a4ef
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitea-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitea-cli/package.nix b/pkgs/by-name/gi/gitea-cli/package.nix
index 968bbbb3157e..9023ecff6dfd 100644
--- a/pkgs/by-name/gi/gitea-cli/package.nix
+++ b/pkgs/by-name/gi/gitea-cli/package.nix
@@ -12,7 +12,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "gitea-cli";
-  version = "2.1.0";
+  version = "2.3.0";
 
   __structuredAttrs = true;
 
@@ -21,10 +21,10 @@ buildGoModule (finalAttrs: {
     owner = "gitea";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RWQ+LRgZH0atFF9FkrxBRFncHSa8lL08KpbWuvWzXKQ=";
+    hash = "sha256-TSQ8uIIPYNNJP9ZIf6jFbaJDEvGRKb5zcDh/Ze5EXMk=";
   };
 
-  vendorHash = "sha256-HC/vkzbsWDA80R1L43AX+NMt6dHuzTOaCG929RWdwlo=";
+  vendorHash = "sha256-BruKK3robhK9VMYaO6QOE30Z2/sTwaLmwPpRN4UFTzM=";
 
   nativeBuildInputs = [ installShellFiles ];
 
