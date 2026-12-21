From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] pangolin-cli: 0.23.0 -> 0.24.2
Date: Mon, 21 Dec 2026 21:33:49 +0000
Message-ID: <605724.patch.a95da7dfcf0d@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/a95da7dfcf0d3ea32dd43229107c0c689358b535
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pangolin-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/pangolin-cli/package.nix b/pkgs/by-name/pa/pangolin-cli/package.nix
index 6fff7c0faad2..1753bbaaac21 100644
--- a/pkgs/by-name/pa/pangolin-cli/package.nix
+++ b/pkgs/by-name/pa/pangolin-cli/package.nix
@@ -11,13 +11,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "pangolin-cli";
-  version = "0.23.0";
+  version = "0.24.2";
 
   src = fetchFromGitHub {
     owner = "fosrl";
     repo = "cli";
     tag = finalAttrs.version;
-    hash = "sha256-7qsVrbgBPk68ZzBn8v1AJqp9X3puPlglvRRGzVSUsWU=";
+    hash = "sha256-FH16l95S+b78LISb9rpH8rj5TLLOq1HtjyqVzY7y934=";
   };
 
   ldflags = [
@@ -26,7 +26,7 @@ buildGoModule (finalAttrs: {
     "-X github.com/fosrl/cli/internal/config.ManagedBy=nix"
   ];
 
-  vendorHash = "sha256-ngnCnF3svk5kPuACn+oM6fTjQQr/9EEMLnW+kAQTOlY=";
+  vendorHash = "sha256-9G03J61FuZQn8sh8tzGcd+qZXjU3yQ2js2qgD1S7e3s=";
 
   nativeBuildInputs = [ installShellFiles ];
 
