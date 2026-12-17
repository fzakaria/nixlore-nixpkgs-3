From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zwave-js-server-python: 0.75.0 -> 0.76.0
Date: Thu, 17 Dec 2026 23:51:28 +0000
Message-ID: <604006.patch.6f79e8f14ee8@nixpkgs.nixlore.dev>
In-Reply-To: <604006@nixpkgs.nixlore.dev>
References: <604006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604006/commits/6f79e8f14ee84f9417fe0a30b9d1c807191683e3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zwave-js-server-python/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zwave-js-server-python/default.nix b/pkgs/development/python-modules/zwave-js-server-python/default.nix
index 3fe9de328f39..fc67f9ee0f47 100644
--- a/pkgs/development/python-modules/zwave-js-server-python/default.nix
+++ b/pkgs/development/python-modules/zwave-js-server-python/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "zwave-js-server-python";
-  version = "0.75.0";
+  version = "0.76.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "zwave-js-server-python";
     tag = finalAttrs.version;
-    hash = "sha256-Gi2rxr6gGUDljGViBd6vryQTjHfNbnTfjsoBJeAdiVM=";
+    hash = "sha256-qvwn/WHc5ZrjOY6sDJSo/9uLvjshK8sPWsZ2Xc7MmNo=";
   };
 
   build-system = [ setuptools ];
