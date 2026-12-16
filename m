From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] step-cli: 0.31.0 -> 0.31.1
Date: Wed, 16 Dec 2026 06:16:26 +0000
Message-ID: <603074.patch.47b51ac795f8@nixpkgs.nixlore.dev>
In-Reply-To: <603074@nixpkgs.nixlore.dev>
References: <603074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603074/commits/47b51ac795f844f841482b8137f65fcaed9a5435
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/step-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/step-cli/package.nix b/pkgs/by-name/st/step-cli/package.nix
index dac4a0e10a5a..766193f8d572 100644
--- a/pkgs/by-name/st/step-cli/package.nix
+++ b/pkgs/by-name/st/step-cli/package.nix
@@ -8,7 +8,7 @@
   unixtools,
 }:
 let
-  version = "0.31.0";
+  version = "0.31.1";
 in
 buildGoModule {
   pname = "step-cli";
@@ -18,7 +18,7 @@ buildGoModule {
     owner = "smallstep";
     repo = "cli";
     tag = "v${version}";
-    hash = "sha256-v8insc/+vnc4JVNeHeF3UU+rYdNtMeQkdWxVc+vq7ms=";
+    hash = "sha256-DBS1bhVBw8UiS+snFwMJlelTI3tnQFczY9KKyMec2zw=";
     # this file change depending on git branch status (via .gitattributes)
     # https://github.com/NixOS/nixpkgs/issues/84312
     postFetch = ''
@@ -39,7 +39,7 @@ buildGoModule {
     patchShebangs integration/openssl-jwt.sh
   '';
 
-  vendorHash = "sha256-UNrUy0aWl7w5SmlsxLpmx6WxI2AElHE6llAMLRLi0r0=";
+  vendorHash = "sha256-97WuCPVeuL1MQzjONAfAMRHZAP3HUR2R9sfeFvl35Cw=";
 
   nativeBuildInputs = [ installShellFiles ];
   nativeCheckInputs = [
