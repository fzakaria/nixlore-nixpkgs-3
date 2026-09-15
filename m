From: "William Brockhus" <pickeringw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/17] octoprint.plugins.resource-monitor: 0.3.16 -> 0.5.0
Date: Tue, 15 Sep 2026 07:05:19 +0000
Message-ID: <563470.patch.30d39d744335@nixpkgs.nixlore.dev>
In-Reply-To: <563470@nixpkgs.nixlore.dev>
References: <563470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563470/commits/30d39d744335bef2514a7186760b030a1cb6b8ee
X-GitHub-Login: YodaDaCoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Renaud11232/OctoPrint-Resource-Monitor/compare/0.3.16...0.5.0

Assisted-by: Claude Code (claude-sonnet-5)
---
 pkgs/by-name/oc/octoprint/plugins.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/octoprint/plugins.nix b/pkgs/by-name/oc/octoprint/plugins.nix
index e6156a371132..d2b83414964f 100644
--- a/pkgs/by-name/oc/octoprint/plugins.nix
+++ b/pkgs/by-name/oc/octoprint/plugins.nix
@@ -473,14 +473,14 @@ in
 
   resource-monitor = buildPlugin rec {
     pname = "resource-monitor";
-    version = "0.3.16";
+    version = "0.5.0";
     format = "setuptools";
 
     src = fetchFromGitHub {
       owner = "Renaud11232";
       repo = "OctoPrint-Resource-Monitor";
       rev = version;
-      sha256 = "sha256-w1PBxO+Qf7cSSNocu7BiulZE7kesSa+LGV3uJlmd0ao=";
+      sha256 = "sha256-Q7IvHXp+iWQZORVHZoiJPewC+CY506Oe8WeYJGXnp50=";
     };
 
     propagatedBuildInputs = with super; [ psutil ];
