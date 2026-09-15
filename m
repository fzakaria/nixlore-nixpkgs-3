From: "William Brockhus" <pickeringw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/17] octoprint.plugins.simpleemergencystop: 1.0.5 -> 1.0.7
Date: Tue, 15 Sep 2026 07:05:20 +0000
Message-ID: <563470.patch.a115edeb8c8f@nixpkgs.nixlore.dev>
In-Reply-To: <563470@nixpkgs.nixlore.dev>
References: <563470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563470/commits/a115edeb8c8f8d0dac75575a3515d2ed83df4682
X-GitHub-Login: YodaDaCoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Sebclem/OctoPrint-SimpleEmergencyStop/compare/1.0.5...1.0.7

Assisted-by: Claude Code (claude-sonnet-5)
---
 pkgs/by-name/oc/octoprint/plugins.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/octoprint/plugins.nix b/pkgs/by-name/oc/octoprint/plugins.nix
index d2b83414964f..9e7afe34c9f3 100644
--- a/pkgs/by-name/oc/octoprint/plugins.nix
+++ b/pkgs/by-name/oc/octoprint/plugins.nix
@@ -495,14 +495,14 @@ in
 
   simpleemergencystop = buildPlugin rec {
     pname = "simpleemergencystop";
-    version = "1.0.5";
+    version = "1.0.7";
     format = "setuptools";
 
     src = fetchFromGitHub {
       owner = "Sebclem";
       repo = "OctoPrint-SimpleEmergencyStop";
       rev = version;
-      sha256 = "sha256-MbP3cKa9FPElQ/M8ykYh9kVXl8hNvmGiCHDvjgWvm9k=";
+      sha256 = "sha256-GUi5SBTM32EI0VmkPYCMrDg4cE+2WUqoV3mTdQ67XaA=";
     };
 
     meta = {
