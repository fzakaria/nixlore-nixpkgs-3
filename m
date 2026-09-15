From: "William Brockhus" <pickeringw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] octoprint.plugins.telegram: 1.6.5 -> 1.12.1
Date: Tue, 15 Sep 2026 07:05:23 +0000
Message-ID: <563470.patch.ab43e699fe2e@nixpkgs.nixlore.dev>
In-Reply-To: <563470@nixpkgs.nixlore.dev>
References: <563470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563470/commits/ab43e699fe2efaf15508f141fc93fea9805afc5e
X-GitHub-Login: YodaDaCoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fabianonline/OctoPrint-Telegram/compare/1.6.5...1.12.1

Assisted-by: Claude Code (claude-sonnet-5)
---
 pkgs/by-name/oc/octoprint/plugins.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/octoprint/plugins.nix b/pkgs/by-name/oc/octoprint/plugins.nix
index 41959613e497..0cc9182c1f13 100644
--- a/pkgs/by-name/oc/octoprint/plugins.nix
+++ b/pkgs/by-name/oc/octoprint/plugins.nix
@@ -535,14 +535,14 @@ in
 
   telegram = buildPlugin rec {
     pname = "telegram";
-    version = "1.6.5";
+    version = "1.12.1";
     format = "setuptools";
 
     src = fetchFromGitHub {
       owner = "fabianonline";
       repo = "OctoPrint-Telegram";
       rev = version;
-      sha256 = "sha256-SckJCbPNCflgGYLHFiXy0juCtpvo8YS1BQsFpc1f5rg=";
+      sha256 = "sha256-ITpqj0aiJbpPbXRWnNe4XrO7tnslOynvGo8NkVUTsoE=";
     };
 
     propagatedBuildInputs = with super; [ pillow ];
