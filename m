From: "William Brockhus" <pickeringw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/18] octoprint.plugins.gcodeeditor: 0.2.12 -> 0.2.14
Date: Tue, 15 Sep 2026 07:05:13 +0000
Message-ID: <563470.patch.720196bda511@nixpkgs.nixlore.dev>
In-Reply-To: <563470@nixpkgs.nixlore.dev>
References: <563470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563470/commits/720196bda51192ee27360f6c5b945c16e84e668d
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
index 320e569a7da1..4ce09fd86d5b 100644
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
