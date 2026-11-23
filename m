From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.alexapy: 1.35.0 -> 1.40.2
Date: Mon, 23 Nov 2026 20:32:35 +0000
Message-ID: <592249.patch.0ff55d794898@nixpkgs.nixlore.dev>
In-Reply-To: <592249@nixpkgs.nixlore.dev>
References: <592249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592249/commits/0ff55d794898874d60d1e8ccaf71544321d412d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/alexapy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alexapy/default.nix b/pkgs/development/python-modules/alexapy/default.nix
index 807572269ca8..cc1a20cb10cd 100644
--- a/pkgs/development/python-modules/alexapy/default.nix
+++ b/pkgs/development/python-modules/alexapy/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alexapy";
-  version = "1.35.0";
+  version = "1.40.2";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "keatontaylor";
     repo = "alexapy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LIjO/79Tk3JhbDD/ZTfy8wCiEc1P9HuukgMjIBt7PVw=";
+    hash = "sha256-cMPbTFTOhDnZUawGOTsmZfoXwnV3d0S0UUTzqDotw3U=";
   };
 
   pythonRelaxDeps = [ "aiofiles" ];
