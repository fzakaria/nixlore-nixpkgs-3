From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] aws-c-mqtt: 1.0.0 -> 1.1.5
Date: Sat, 12 Dec 2026 15:19:52 +0000
Message-ID: <601400.patch.0d7502467f5a@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/0d7502467f5a06dd2d07baa56fad00573ca183e6
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151952.yca1_bdtKWSOgn07w71hhFpHTQxvaMlJh_iklNS5NIA@z>

Diff: https://github.com/awslabs/aws-c-mqtt/compare/v1.0.0...v1.1.5
---
 pkgs/by-name/aw/aws-c-mqtt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/aws-c-mqtt/package.nix b/pkgs/by-name/aw/aws-c-mqtt/package.nix
index 5b85d9ba7c68..57e251fb3f9a 100644
--- a/pkgs/by-name/aw/aws-c-mqtt/package.nix
+++ b/pkgs/by-name/aw/aws-c-mqtt/package.nix
@@ -15,13 +15,13 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "aws-c-mqtt";
   # nixpkgs-update: no auto update
-  version = "1.0.0";
+  version = "1.1.5";
 
   src = fetchFromGitHub {
     owner = "awslabs";
     repo = "aws-c-mqtt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6k3Ca25fRPqV+QW0+VEUdbB0JUFjqvZo8R7eaiEby0c=";
+    hash = "sha256-9mw2n/RWq/TGt1LKfSzIb30xyL+6WTEDlcGj9S0olcY=";
   };
 
   nativeBuildInputs = [
