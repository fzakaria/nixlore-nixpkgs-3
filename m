From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbaoPlugins.secrets-oauthapp: 3.4.2 -> 3.4.3
Date: Wed, 23 Dec 2026 17:07:00 +0000
Message-ID: <606543.patch.8f5a08efee0e@nixpkgs.nixlore.dev>
In-Reply-To: <606543@nixpkgs.nixlore.dev>
References: <606543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606543/commits/8f5a08efee0eac77683b2e41ba9292d1f8b5c1fb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/op/openbao/plugins/secrets-oauthapp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openbao/plugins/secrets-oauthapp/package.nix b/pkgs/by-name/op/openbao/plugins/secrets-oauthapp/package.nix
index 68b1de2c48ff..8b957c6b3155 100644
--- a/pkgs/by-name/op/openbao/plugins/secrets-oauthapp/package.nix
+++ b/pkgs/by-name/op/openbao/plugins/secrets-oauthapp/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "openbao-plugin-secrets-oauthapp";
-  version = "3.4.2";
+  version = "3.4.3";
 
   src = fetchFromGitHub {
     owner = "openbao";
     repo = "openbao-plugin-secrets-oauthapp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qzlxsEtbUQNOqA7yBsPunTACtPVb0yu2mr9hlT6jxc4=";
+    hash = "sha256-IpHn7YkEJpMsxAnLsE7BzQQAgKi37ZBd4DX3vuLrLYU=";
   };
 
-  vendorHash = "sha256-O/0kHlcMtBxk+QgVEW/WUGgfp0Vz3haOnoxSGH9fD0A=";
+  vendorHash = "sha256-l/DU+C5hBEdvGS4UfHto0iSiV24WnYJqUifP0J18JkY=";
 
   subPackages = [ "cmd/openbao-plugin-secrets-oauthapp" ];
 
