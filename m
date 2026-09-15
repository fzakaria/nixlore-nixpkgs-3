From: "William Brockhus" <pickeringw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/17] octoprint.plugins.firmwareupdater: 1.14.0 -> 1.15.0
Date: Tue, 15 Sep 2026 07:05:12 +0000
Message-ID: <563470.patch.9aa87f625172@nixpkgs.nixlore.dev>
In-Reply-To: <563470@nixpkgs.nixlore.dev>
References: <563470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563470/commits/9aa87f625172a2bf5fc95a186bd46a02ac57569f
X-GitHub-Login: YodaDaCoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/OctoPrint/OctoPrint-FirmwareUpdater/compare/1.14.0...1.15.0

Assisted-by: Claude Code (claude-sonnet-5)
---
 pkgs/by-name/oc/octoprint/plugins.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/octoprint/plugins.nix b/pkgs/by-name/oc/octoprint/plugins.nix
index a025056468c3..1cbec2da7013 100644
--- a/pkgs/by-name/oc/octoprint/plugins.nix
+++ b/pkgs/by-name/oc/octoprint/plugins.nix
@@ -192,14 +192,14 @@ in
 
   firmwareupdater = buildPlugin rec {
     pname = "firmwareupdater";
-    version = "1.14.0";
+    version = "1.15.0";
     format = "setuptools";
 
     src = fetchFromGitHub {
       owner = "OctoPrint";
       repo = "OctoPrint-FirmwareUpdater";
       rev = version;
-      sha256 = "sha256-CUNjM/IJJS/lqccZ2B0mDOzv3k8AgmDreA/X9wNJ7iY=";
+      sha256 = "sha256-Q/I2QkLM21DgwT/mM7ppAJRoIBOx1QMvI/FPUnRTrfs=";
     };
 
     propagatedBuildInputs = with super; [ pyserial ];
