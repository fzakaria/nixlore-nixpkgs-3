From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/54] home-assistant-custom-components.meshcore: 3.0.6 -> 3.0.7
Date: Sat, 19 Dec 2026 22:24:06 +0000
Message-ID: <604828.patch.d543f4b624ea@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/d543f4b624eaa9a0db879de6025311f08e92e18c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219222406.gjW4qfqOwzxWzPROvKxLo3ZQCPeGCKvqwd9rIVZix7Y@z>

Diff: https://github.com/meshcore-dev/meshcore-ha/compare/v3.0.6...v3.0.7

Changelog: https://github.com/meshcore-dev/meshcore-ha/releases/tag/v3.0.7
---
 .../home-assistant/custom-components/meshcore/package.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/meshcore/package.nix b/pkgs/servers/home-assistant/custom-components/meshcore/package.nix
index 8bde96d05671..a02a9de7033b 100644
--- a/pkgs/servers/home-assistant/custom-components/meshcore/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/meshcore/package.nix
@@ -15,13 +15,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "meshcore-dev";
   domain = "meshcore";
-  version = "3.0.6";
+  version = "3.0.7";
 
   src = fetchFromGitHub {
     owner = "meshcore-dev";
     repo = "meshcore-ha";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gXpHqc3/E86jE/pds/6TJo0YmXflUfcpc9QwlHYtfxc=";
+    hash = "sha256-4FlclhzjLmuHZRLOFPc7x/uFCyNvM3xin5fvoCU0bEw=";
   };
 
   dependencies = [
