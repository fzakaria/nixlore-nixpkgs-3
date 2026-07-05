From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.livekit-protocol: 1.1.17 -> 2.1.0
Date: Sun, 05 Jul 2026 13:57:01 +0000
Message-ID: <538677.patch.00ee001d3d7c@nixpkgs.nixlore.dev>
In-Reply-To: <538677@nixpkgs.nixlore.dev>
References: <538677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538677/commits/00ee001d3d7ce7c15914b043878b91d7ced2e5d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/livekit-protocol/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/livekit-protocol/default.nix b/pkgs/development/python-modules/livekit-protocol/default.nix
index a752f7eadb0e..d7d1872ac4d4 100644
--- a/pkgs/development/python-modules/livekit-protocol/default.nix
+++ b/pkgs/development/python-modules/livekit-protocol/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "livekit-protocol";
-  version = "1.1.17";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "livekit";
     repo = "python-sdks";
     tag = "protocol-v${version}";
-    hash = "sha256-XTBQi1ckwHw7bpd2jQWqwhDXO0iHQRirc2GjfDtYILA=";
+    hash = "sha256-2V3egk5RzoFhr/PJRiGs+IRiA7/Xji4RDHisaLLog/E=";
   };
 
   pypaBuildFlags = [ "livekit-protocol" ];
