From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.datalab-platform: 1.4.1 -> 1.4.3
Date: Mon, 14 Dec 2026 17:27:48 +0000
Message-ID: <602403.patch.79d8860581be@nixpkgs.nixlore.dev>
In-Reply-To: <602403@nixpkgs.nixlore.dev>
References: <602403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602403/commits/79d8860581beb7a108d42e442ac61d01fbfe846d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/DataLab-Platform/DataLab/releases/tag/v1.4.3
Diff: https://github.com/DataLab-Platform/DataLab/compare/v1.4.1...v1.4.3

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit b11b62edfa295fcc2314d20586072a9ea40081a8)
---
 pkgs/development/python-modules/datalab-platform/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/datalab-platform/default.nix b/pkgs/development/python-modules/datalab-platform/default.nix
index d8704c012d31..e39fbaa2b43e 100644
--- a/pkgs/development/python-modules/datalab-platform/default.nix
+++ b/pkgs/development/python-modules/datalab-platform/default.nix
@@ -64,14 +64,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "datalab-platform";
-  version = "1.4.1";
+  version = "1.4.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "DataLab-Platform";
     repo = "DataLab";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hbGXTjuSScPgC/nIocIqJWiO5w7DEjCGwh0+iNZTWk0=";
+    hash = "sha256-VzNo5eFo6iVX/UhAB8c27Esw45tnTOAdELzAl3ZsgAs=";
   };
 
   nativeBuildInputs = [
