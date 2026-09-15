From: "William Brockhus" <pickeringw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/17] octoprint.plugins.costestimation: 3.4.0 -> 3.5.0
Date: Tue, 15 Sep 2026 07:05:10 +0000
Message-ID: <563470.patch.eefffeb95665@nixpkgs.nixlore.dev>
In-Reply-To: <563470@nixpkgs.nixlore.dev>
References: <563470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563470/commits/eefffeb95665fdc2ceba9459480139ad85ab539f
X-GitHub-Login: YodaDaCoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/OllisGit/OctoPrint-CostEstimation/compare/3.4.0...3.5.0

Assisted-by: Claude Code (claude-sonnet-5)
---
 pkgs/by-name/oc/octoprint/plugins.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/octoprint/plugins.nix b/pkgs/by-name/oc/octoprint/plugins.nix
index b89d8054c714..9828961d6581 100644
--- a/pkgs/by-name/oc/octoprint/plugins.nix
+++ b/pkgs/by-name/oc/octoprint/plugins.nix
@@ -92,14 +92,14 @@ in
 
   costestimation = buildPlugin rec {
     pname = "costestimation";
-    version = "3.4.0";
+    version = "3.5.0";
     format = "setuptools";
 
     src = fetchFromGitHub {
       owner = "OllisGit";
       repo = "OctoPrint-CostEstimation";
       rev = version;
-      sha256 = "sha256-04OPa/RpM8WehUmOp195ocsAjAvKdVY7iD5ybzQO7Dg=";
+      sha256 = "sha256-zlUXg+UHx3DOo8RJXlt1tMoXJZPwFydkKMds/z1ZnQY=";
     };
 
     meta = {
