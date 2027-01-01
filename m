From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] panicparse: 2.5.0 -> 2.6.0
Date: Fri, 01 Jan 2027 21:44:25 +0000
Message-ID: <610310.patch.302b87ab1336@nixpkgs.nixlore.dev>
In-Reply-To: <610310@nixpkgs.nixlore.dev>
References: <610310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610310/commits/302b87ab1336d8dc90c4022f1356f8733ffcc9ca
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/maruel/panicparse/releases/tag/v2.6.0

Assisted-by: Claude Code (claude-sonnet-5-6)
---
 pkgs/by-name/pa/panicparse/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/panicparse/package.nix b/pkgs/by-name/pa/panicparse/package.nix
index e7e676b0575d..8ad43c30afbd 100644
--- a/pkgs/by-name/pa/panicparse/package.nix
+++ b/pkgs/by-name/pa/panicparse/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "panicparse";
-  version = "2.5.0";
+  version = "2.6.0";
 
   src = fetchFromGitHub {
     owner = "maruel";
     repo = "panicparse";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-vVCPfuLAKPTt5IWI4aNSocZXf9Mct9GoF3Cvgq6lAow=";
+    sha256 = "sha256-PIGnMOG3e2hVzitVOv5L0MGA2TKIBeQHait1d6APSOo=";
   };
 
-  vendorHash = "sha256-eCojW2t8n+xhah5UCshGprj7cZ1Kmh0Z+B2V8Y+wW1w=";
+  vendorHash = "sha256-WICtBWNtfOE9s3CFk7ZLqioXKYZ634GS/kv+MWE3q3A=";
 
   subPackages = [ "." ];
 
