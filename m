From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxModules.oidc: 0.10.0 -> 0.11.0
Date: Sat, 02 Jan 2027 17:12:34 +0000
Message-ID: <610682.patch.d18b77f24e23@nixpkgs.nixlore.dev>
In-Reply-To: <610682@nixpkgs.nixlore.dev>
References: <610682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610682/commits/d18b77f24e238d9e78989c1b2b19b10561c74650
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules/oidc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/modules/oidc/package.nix b/pkgs/servers/http/nginx/modules/oidc/package.nix
index bc5b7510807c..09b0f62e70a4 100644
--- a/pkgs/servers/http/nginx/modules/oidc/package.nix
+++ b/pkgs/servers/http/nginx/modules/oidc/package.nix
@@ -7,14 +7,14 @@
 }:
 mkNginxPlugin (finalAttrs: {
   pname = "oidc";
-  version = "0.10.0";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
     owner = "kjdev";
     repo = "nginx-oidc";
     rev = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-jwTzUwkPUlnuZ497k8eae3vzjWlAllewngrtM5Bhv8g=";
+    hash = "sha256-ieyH2uTWZcKuEUGVSBZ/jSuxUNWZFVqGb0/hNbOsZ8k=";
   };
 
   buildInputs = [
