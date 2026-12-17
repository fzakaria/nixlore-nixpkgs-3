From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.twilio: 9.14.0 -> 9.14.1
Date: Thu, 17 Dec 2026 03:06:53 +0000
Message-ID: <603492.patch.cb478d8b8941@nixpkgs.nixlore.dev>
In-Reply-To: <603492@nixpkgs.nixlore.dev>
References: <603492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603492/commits/cb478d8b89414c080ff2ff021900933234740ae6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/twilio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/twilio/default.nix b/pkgs/development/python-modules/twilio/default.nix
index 601d67a3a63f..8e68278ae72f 100644
--- a/pkgs/development/python-modules/twilio/default.nix
+++ b/pkgs/development/python-modules/twilio/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "twilio";
-  version = "9.14.0";
+  version = "9.14.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "twilio";
     repo = "twilio-python";
     tag = finalAttrs.version;
-    hash = "sha256-S+WHzNpRqrqAn2TPaRGeWNyq3T27VNbjheoOkjO2pRM=";
+    hash = "sha256-f2DDdfTeIO9dqsqQNrqk4X1D1UxBsJyhEjaBfIXm03I=";
   };
 
   # https://github.com/twilio/twilio-python/pull/919
