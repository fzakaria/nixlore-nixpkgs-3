From: "William Brockhus" <pickeringw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/18] octoprint.plugins.marlingcodedocumentation: 0.13.0 -> 0.20.0
Date: Tue, 15 Sep 2026 07:05:14 +0000
Message-ID: <563470.patch.5cbe215d46da@nixpkgs.nixlore.dev>
In-Reply-To: <563470@nixpkgs.nixlore.dev>
References: <563470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563470/commits/5cbe215d46dab258488c8f342dc9c6b8438c312c
X-GitHub-Login: YodaDaCoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/costas-basdekis/MarlinGcodeDocumentation/compare/v0.13.0...v0.20.0

Assisted-by: Claude Code (claude-sonnet-5)
---
 pkgs/by-name/oc/octoprint/plugins.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/octoprint/plugins.nix b/pkgs/by-name/oc/octoprint/plugins.nix
index 4ce09fd86d5b..e72d7bb775a0 100644
--- a/pkgs/by-name/oc/octoprint/plugins.nix
+++ b/pkgs/by-name/oc/octoprint/plugins.nix
@@ -254,14 +254,14 @@ in
 
   marlingcodedocumentation = buildPlugin rec {
     pname = "marlingcodedocumentation";
-    version = "0.13.0";
+    version = "0.20.0";
     format = "setuptools";
 
     src = fetchFromGitHub {
       owner = "costas-basdekis";
       repo = "MarlinGcodeDocumentation";
       rev = "v${version}";
-      sha256 = "sha256-3ay6iCxZk8QkFM/2Y14VTpPoxr6NXq14BFSHofn3q7I=";
+      sha256 = "sha256-UuSDrepr5ey2EFxQnOG+cqetRLrrqZEqs4kXAxMjoQc=";
     };
 
     meta = {
