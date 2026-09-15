From: "William Brockhus" <pickeringw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] octoprint.plugins.prusaslicerthumbnails: 1.0.8 -> 1.2.3
Date: Tue, 15 Sep 2026 07:05:19 +0000
Message-ID: <563470.patch.0e437b11b528@nixpkgs.nixlore.dev>
In-Reply-To: <563470@nixpkgs.nixlore.dev>
References: <563470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563470/commits/0e437b11b52869a054171bb2b06fe6bd32d78c8b
X-GitHub-Login: YodaDaCoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jneilliii/OctoPrint-PrusaSlicerThumbnails/compare/1.0.8...1.2.3

Assisted-by: Claude Code (claude-sonnet-5)
---
 pkgs/by-name/oc/octoprint/plugins.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/octoprint/plugins.nix b/pkgs/by-name/oc/octoprint/plugins.nix
index bf5439a01de5..2e11ee4b2b63 100644
--- a/pkgs/by-name/oc/octoprint/plugins.nix
+++ b/pkgs/by-name/oc/octoprint/plugins.nix
@@ -422,14 +422,14 @@ in
 
   prusaslicerthumbnails = buildPlugin rec {
     pname = "prusaslicerthumbnails";
-    version = "1.0.8";
+    version = "1.2.3";
     format = "setuptools";
 
     src = fetchFromGitHub {
       owner = "jneilliii";
       repo = "OctoPrint-PrusaSlicerThumbnails";
       rev = version;
-      sha256 = "sha256-5TUx64i3VIUXtpIf4mo3hP//kXE+LuuLaZEJYgv4hVs=";
+      sha256 = "sha256-lcBdUPWffQqQi+JwAywXUilw9m/kGlx3nW5tDTmG3pk=";
     };
 
     propagatedBuildInputs = with super; [ psutil ];
