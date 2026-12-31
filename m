From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioslimproto: 3.7.0 -> 3.7.2
Date: Thu, 31 Dec 2026 18:53:06 +0000
Message-ID: <609921.patch.6edb266588a3@nixpkgs.nixlore.dev>
In-Reply-To: <609921@nixpkgs.nixlore.dev>
References: <609921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609921/commits/6edb266588a3fb63583b3add1b609ad7743d011c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231185306.Jdva9ypEqJ5Ps1jEtV9mBZJAFAH8M92FYTvSFVnrueU@z>

---
 pkgs/development/python-modules/aioslimproto/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioslimproto/default.nix b/pkgs/development/python-modules/aioslimproto/default.nix
index 553a9f82aa26..1fe4d76b3c2a 100644
--- a/pkgs/development/python-modules/aioslimproto/default.nix
+++ b/pkgs/development/python-modules/aioslimproto/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioslimproto";
-  version = "3.7.0";
+  version = "3.7.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "music-assistant";
     repo = "aioslimproto";
     tag = finalAttrs.version;
-    hash = "sha256-YBUuIEJA8SqBQAQTCmlrfthuUCWqMORBaBjK1ttKmeE=";
+    hash = "sha256-sNAdbQM6okks7bOz5gP3FN9vJvhWNSGjCMXftvGEd2M=";
   };
 
   nativeBuildInputs = [
