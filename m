From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/54] home-assistant-custom-components.tibber_local: 2026.12.5 -> 2026.12.7
Date: Sat, 19 Dec 2026 22:24:12 +0000
Message-ID: <604828.patch.3598b991b3c8@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/3598b991b3c8bc8d6169578ab9953596d1162fa1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219222412.tbnKuRzF43dxj-Vcs4pE3uG4ttk-1q7bz_ZqxudGiH8@z>

Diff: https://github.com/marq24/ha-tibber-pulse-local/compare/2026.12.5...2026.12.7

Changelog: https://github.com/marq24/ha-tibber-pulse-local/releases/tag/2026.12.7
---
 .../home-assistant/custom-components/tibber_local/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/tibber_local/package.nix b/pkgs/servers/home-assistant/custom-components/tibber_local/package.nix
index 7087917eae47..c4dfe5540e19 100644
--- a/pkgs/servers/home-assistant/custom-components/tibber_local/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/tibber_local/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent rec {
   owner = "marq24";
   domain = "tibber_local";
-  version = "2026.12.5";
+  version = "2026.12.7";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "ha-tibber-pulse-local";
     tag = version;
-    hash = "sha256-uAPZCbnUUiwRc6mT1inkzmmYgZPGIWF/LygDhT7S4rU=";
+    hash = "sha256-rEjM4p2wpmZCN1re3CyfHu2rPdvVCMON96dxUyLnsvY=";
   };
 
   dependencies = [
