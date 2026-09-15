From: "William Brockhus" <pickeringw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/18] octoprint.plugins.mqtt: 0.8.16 -> 0.8.17
Date: Tue, 15 Sep 2026 07:05:15 +0000
Message-ID: <563470.patch.340d099c020f@nixpkgs.nixlore.dev>
In-Reply-To: <563470@nixpkgs.nixlore.dev>
References: <563470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563470/commits/340d099c020f0ef5b3a99f0b337c5b4454047e59
X-GitHub-Login: YodaDaCoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/OctoPrint/OctoPrint-MQTT/compare/0.8.16...0.8.17

Assisted-by: Claude Code (claude-sonnet-5)
---
 pkgs/by-name/oc/octoprint/plugins.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/octoprint/plugins.nix b/pkgs/by-name/oc/octoprint/plugins.nix
index e72d7bb775a0..e7fed8cea77b 100644
--- a/pkgs/by-name/oc/octoprint/plugins.nix
+++ b/pkgs/by-name/oc/octoprint/plugins.nix
@@ -274,14 +274,14 @@ in
 
   mqtt = buildPlugin rec {
     pname = "mqtt";
-    version = "0.8.16";
+    version = "0.8.17";
     format = "setuptools";
 
     src = fetchFromGitHub {
       owner = "OctoPrint";
       repo = "OctoPrint-MQTT";
       rev = version;
-      sha256 = "sha256-K8DydzmsDzWn5GXpxPGvAHDFpgk/mbyVBflCgOoB94U=";
+      sha256 = "sha256-+6pOdBew38NbYOV1/syJdw+4tP1I+sJRuiDXqelef34=";
     };
 
     propagatedBuildInputs = with super; [ paho-mqtt ];
