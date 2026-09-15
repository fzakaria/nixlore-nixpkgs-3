From: "William Brockhus" <pickeringw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/17] octoprint.plugins.gcodeeditor: 0.2.12 -> 0.2.14
Date: Tue, 15 Sep 2026 07:05:13 +0000
Message-ID: <563470.patch.b612844754a4@nixpkgs.nixlore.dev>
In-Reply-To: <563470@nixpkgs.nixlore.dev>
References: <563470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563470/commits/b612844754a4889071d95da03d33c00fa0f01a7c
X-GitHub-Login: YodaDaCoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ieatacid/OctoPrint-GcodeEditor/compare/0.2.12...0.2.14

Assisted-by: Claude Code (claude-sonnet-5)
---
 pkgs/by-name/oc/octoprint/plugins.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/octoprint/plugins.nix b/pkgs/by-name/oc/octoprint/plugins.nix
index 1cbec2da7013..592df0b59af0 100644
--- a/pkgs/by-name/oc/octoprint/plugins.nix
+++ b/pkgs/by-name/oc/octoprint/plugins.nix
@@ -234,14 +234,14 @@ in
 
   gcodeeditor = buildPlugin rec {
     pname = "gcodeeditor";
-    version = "0.2.12";
+    version = "0.2.14";
     format = "setuptools";
 
     src = fetchFromGitHub {
       owner = "ieatacid";
       repo = "OctoPrint-GcodeEditor";
       rev = version;
-      sha256 = "sha256-1Sk2ri3DKW8q8VJ/scFjpRsz65Pwt8OEURP1k70aydE=";
+      sha256 = "sha256-RpRyTR/iHUsVtzEVVoJ0iCOBWwOJa/oerPOGW/9WdrA=";
     };
 
     meta = {
