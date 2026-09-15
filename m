From: "William Brockhus" <pickeringw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] octoprint.plugins.dashboard: 1.18.3 -> 1.19.13
Date: Tue, 15 Sep 2026 07:05:25 +0000
Message-ID: <563470.patch.dcb487505cb8@nixpkgs.nixlore.dev>
In-Reply-To: <563470@nixpkgs.nixlore.dev>
References: <563470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563470/commits/dcb487505cb85f9ec49f614659d848f2e89c5e84
X-GitHub-Login: YodaDaCoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/StefanCohen/OctoPrint-Dashboard/compare/1.18.3...1.19.13

Assisted-by: Claude Code (claude-sonnet-5)
---
 pkgs/by-name/oc/octoprint/plugins.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/octoprint/plugins.nix b/pkgs/by-name/oc/octoprint/plugins.nix
index 39d049e73b0c..3ca03cb85c0c 100644
--- a/pkgs/by-name/oc/octoprint/plugins.nix
+++ b/pkgs/by-name/oc/octoprint/plugins.nix
@@ -657,14 +657,14 @@ in
 
   dashboard = buildPlugin rec {
     pname = "dashboard";
-    version = "1.18.3";
+    version = "1.19.13";
     format = "setuptools";
 
     src = fetchFromGitHub {
       owner = "StefanCohen";
       repo = "OctoPrint-Dashboard";
       rev = version;
-      sha256 = "sha256-hLHT3Uze/6PlOCEICVZ2ieFTyXgcqCvgHOlIIEquujg=";
+      sha256 = "sha256-3PLUW6U8PPADHrQ2DtT6vfQb42hDZDfxT8UWfas6oDU=";
     };
 
     meta = {
