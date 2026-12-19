From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/54] home-assistant-custom-components.frigidaire: 0.4.2 -> 0.4.5
Date: Sat, 19 Dec 2026 22:24:01 +0000
Message-ID: <604828.patch.f5925b9c55ef@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/f5925b9c55ef592daa0634c2811d35905f470a3c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219222401.nPjbuPjqGZqv4trB8nQouFNFf1pTFJmpHj_IqLupLF0@z>

Diff: https://github.com/bm1549/home-assistant-frigidaire/compare/0.4.2...0.4.5
---
 .../home-assistant/custom-components/frigidaire/package.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/frigidaire/package.nix b/pkgs/servers/home-assistant/custom-components/frigidaire/package.nix
index 93a1169cac90..92995b5949c4 100644
--- a/pkgs/servers/home-assistant/custom-components/frigidaire/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/frigidaire/package.nix
@@ -7,13 +7,13 @@
 buildHomeAssistantComponent rec {
   owner = "bm1549";
   domain = "frigidaire";
-  version = "0.4.2";
+  version = "0.4.5";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "home-assistant-frigidaire";
     tag = version;
-    hash = "sha256-hPekzDI8C9k44cS/Rb1Xxo903HHPDUWUjR9BdY1kK1o=";
+    hash = "sha256-37Boo4Z+uB4kFTJUNAj8G3bYx++Bf3seAhwOnH72IEA=";
   };
 
   dependencies = [ frigidaire ];
