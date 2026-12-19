From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/19] home-assistant.frontend: 20261125.5 -> 20261125.7
Date: Sat, 19 Dec 2026 22:23:51 +0000
Message-ID: <604828.patch.d095f3c53133@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/d095f3c531333650e627535bb2743c095775424a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219222351.Hbj4ZtPneog_mdrElD3rW9Q894x8fSMNC1NTQQT32CE@z>

Changelog: https://github.com/home-assistant/frontend/releases/tag/20261125.7
---
 pkgs/servers/home-assistant/frontend.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/frontend.nix b/pkgs/servers/home-assistant/frontend.nix
index 54970d6d5ddc..c8285bf9ad63 100644
--- a/pkgs/servers/home-assistant/frontend.nix
+++ b/pkgs/servers/home-assistant/frontend.nix
@@ -8,7 +8,7 @@ buildPythonPackage (finalAttrs: {
   # the frontend version corresponding to a specific home-assistant version can be found here
   # https://github.com/home-assistant/home-assistant/blob/master/homeassistant/components/frontend/manifest.json
   pname = "home-assistant-frontend";
-  version = "20261125.5";
+  version = "20261125.7";
   format = "wheel";
 
   src = fetchPypi {
@@ -17,7 +17,7 @@ buildPythonPackage (finalAttrs: {
     pname = "home_assistant_frontend";
     dist = "py3";
     python = "py3";
-    hash = "sha256-qSawQxjYoIaoaJL2ymm4Hg2MrXDyQIzuszA76GttG3Q=";
+    hash = "sha256-KznrnQ04tmapt5P8OUP52hQ3wwr1CeTiZsxb6wxHYMU=";
   };
 
   # there is nothing to strip in this package
