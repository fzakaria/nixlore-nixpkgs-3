From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/54] home-assistant-custom-components.arpscan_tracker: 2.3.1 -> 2.3.2
Date: Sat, 19 Dec 2026 22:23:56 +0000
Message-ID: <604828.patch.3b7b74d96c76@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/3b7b74d96c767dcc9994ae638c49eba56b86d182
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219222356.lZASjDCm1nmFMpmI3eGbsb3gJXXaHe07M_rZ5giQqpw@z>

Diff: https://github.com/cyberjunky/home-assistant-arpscan_tracker/compare/2.3.1...2.3.2

Changelog: https://github.com/cyberjunky/home-assistant-arpscan_tracker/releases/tag/2.3.2
---
 .../custom-components/arpscan_tracker/package.nix             | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/arpscan_tracker/package.nix b/pkgs/servers/home-assistant/custom-components/arpscan_tracker/package.nix
index 6d30b9902ab1..be577e19ba40 100644
--- a/pkgs/servers/home-assistant/custom-components/arpscan_tracker/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/arpscan_tracker/package.nix
@@ -9,13 +9,13 @@
 buildHomeAssistantComponent rec {
   owner = "cyberjunky";
   domain = "arpscan_tracker";
-  version = "2.3.1";
+  version = "2.3.2";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "home-assistant-arpscan_tracker";
     tag = version;
-    hash = "sha256-RhPaL9gqxFD4HzW2+OaD2hpMy4cQejSPrxjzXYsxTIM=";
+    hash = "sha256-QbIwfKBXl4Fc4NlpGRpOXN5ymbvSSqST1u09OpQcJgk=";
   };
 
   dependencies = [
