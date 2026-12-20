From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.toothbrush-card: 0.44.0 -> 0.50.0
Date: Sun, 20 Dec 2026 01:37:30 +0000
Message-ID: <604893.patch.225f0cd08643@nixpkgs.nixlore.dev>
In-Reply-To: <604893@nixpkgs.nixlore.dev>
References: <604893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604893/commits/225f0cd08643a46b14eeb9718df0d9ba520aabc7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/toothbrush-card/package.nix     | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/toothbrush-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/toothbrush-card/package.nix
index 2de010cbc6a2..f3daa60da18b 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/toothbrush-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/toothbrush-card/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "toothbrush-card";
-  version = "0.44.0";
+  version = "0.50.0";
 
   src = fetchFromGitHub {
     owner = "mtheli";
     repo = "toothbrush-card";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-M0a+CSMXaroEOJrpZbhWWoC8kIM1RYPfuyqmxvsih8I=";
+    hash = "sha256-lHAIDvi6xnkdGL2yfNLuSe3na9CVWK34ggrID5xmBOk=";
   };
 
-  npmDepsHash = "sha256-qDU2OxUKuDoZhA7BQmBK424sTwNty/YTh3u7P99M3PQ=";
+  npmDepsHash = "sha256-61t9BZccBUrJUQfCx558DmSEVkWMMNLDetTSavnNpLA=";
 
   postPatch = ''
     # do not embed build time
