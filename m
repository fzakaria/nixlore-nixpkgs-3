From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tuya-device-handlers: 2026.12.2 -> 2027.1.0
Date: Fri, 25 Dec 2026 06:13:13 +0000
Message-ID: <607130.patch.51501d94a08d@nixpkgs.nixlore.dev>
In-Reply-To: <607130@nixpkgs.nixlore.dev>
References: <607130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607130/commits/51501d94a08d622934a25fb1fcd86293571a0d67
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tuya-device-handlers/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tuya-device-handlers/default.nix b/pkgs/development/python-modules/tuya-device-handlers/default.nix
index 9cc900860ca7..165f2d5cb3f2 100644
--- a/pkgs/development/python-modules/tuya-device-handlers/default.nix
+++ b/pkgs/development/python-modules/tuya-device-handlers/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tuya-device-handlers";
-  version = "2026.12.2";
+  version = "2027.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "tuya-device-handlers";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-p4SdI2rbrh+nZhEtrLi2i9NFkb4SssLXqW5Y7xoTa2w=";
+    hash = "sha256-0PVvJzPfSmx3ed4C5GWWQeO+lDlM8nk1v434f7ZCZ20=";
   };
 
   postPatch = ''
