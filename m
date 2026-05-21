From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] fishPlugins.humantime-fish: fix version date
Date: Thu, 21 May 2026 14:28:05 +0000
Message-ID: <522675.patch.e91f44590b77@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/e91f44590b775b7135db9e6e205083672d4e7286
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/jorgebucaran/humantime.fish/commit/53b2adb4c6aff0da569c931a3cc006efcd0e7219 was made at 2021-01-16
---
 pkgs/shells/fish/plugins/humantime-fish.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/shells/fish/plugins/humantime-fish.nix b/pkgs/shells/fish/plugins/humantime-fish.nix
index 89be08861cdf..5f9088f03f1e 100644
--- a/pkgs/shells/fish/plugins/humantime-fish.nix
+++ b/pkgs/shells/fish/plugins/humantime-fish.nix
@@ -6,7 +6,7 @@
 }:
 buildFishPlugin {
   pname = "humantime-fish";
-  version = "1.0.0-unstable-2022-04-08";
+  version = "1.0.0-unstable-2021-01-16";
 
   src = fetchFromGitHub {
     owner = "jorgebucaran";
