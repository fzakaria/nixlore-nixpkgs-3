From: "William Brockhus" <pickeringw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/17] octoprint.plugins.displaylayerprogress: 1.26.0 -> 1.28.0
Date: Tue, 15 Sep 2026 07:05:11 +0000
Message-ID: <563470.patch.c1bac8e9c2f6@nixpkgs.nixlore.dev>
In-Reply-To: <563470@nixpkgs.nixlore.dev>
References: <563470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563470/commits/c1bac8e9c2f63a9d432c76b35408bbd7e649a6cf
X-GitHub-Login: YodaDaCoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/OllisGit/OctoPrint-DisplayLayerProgress/compare/1.26.0...1.28.0

Assisted-by: Claude Code (claude-sonnet-5)
---
 pkgs/by-name/oc/octoprint/plugins.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/octoprint/plugins.nix b/pkgs/by-name/oc/octoprint/plugins.nix
index 9828961d6581..a025056468c3 100644
--- a/pkgs/by-name/oc/octoprint/plugins.nix
+++ b/pkgs/by-name/oc/octoprint/plugins.nix
@@ -152,14 +152,14 @@ in
 
   displaylayerprogress = buildPlugin rec {
     pname = "displaylayerprogress";
-    version = "1.26.0";
+    version = "1.28.0";
     format = "setuptools";
 
     src = fetchFromGitHub {
       owner = "OllisGit";
       repo = "OctoPrint-DisplayLayerProgress";
       rev = version;
-      sha256 = "sha256-hhHc2SPixZCPJzCP8enMMWNYaYbNZAU0lNSx1B0d++4=";
+      sha256 = "sha256-FoQGv7a3ktodyQKOwR69/9Up+wPoW5NDq+k5LfP9WYs=";
     };
 
     meta = {
