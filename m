From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fishPlugins.fzf-fish: 11.0 -> 11.1
Date: Thu, 24 Dec 2026 07:29:11 +0000
Message-ID: <606804.patch.fdd2e5b516c1@nixpkgs.nixlore.dev>
In-Reply-To: <606804@nixpkgs.nixlore.dev>
References: <606804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606804/commits/fdd2e5b516c10f739d23f315704a76c17eefd5fc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/fzf-fish.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/shells/fish/plugins/fzf-fish.nix b/pkgs/shells/fish/plugins/fzf-fish.nix
index 0ff1e84d1fb8..f6947d8622c4 100644
--- a/pkgs/shells/fish/plugins/fzf-fish.nix
+++ b/pkgs/shells/fish/plugins/fzf-fish.nix
@@ -16,13 +16,13 @@ let
 in
 buildFishPlugin (finalAttrs: {
   pname = "fzf.fish";
-  version = "11.0";
+  version = "11.1";
 
   src = fetchFromGitHub {
     owner = "PatrickF1";
     repo = "fzf.fish";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-H7HgYT+okuVXo2SinrSs+hxAKCn4Q4su7oMbebKd/7s=";
+    hash = "sha256-LXum5P04r5m5fJwcsrKtvz11e226KWwtrK059Rb3OmE=";
   };
 
   nativeCheckInputs = [
