From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python3Packages.datalab-platform: 1.4.1 -> 1.4.2
Date: Wed, 09 Dec 2026 05:18:27 +0000
Message-ID: <599695.patch.d9295e463ea1@nixpkgs.nixlore.dev>
In-Reply-To: <599695@nixpkgs.nixlore.dev>
References: <599695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599695/commits/d9295e463ea184f09eef766b476321340f665b04
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209051827.YEUrlZQOH87T6zfJSIuSLJ03FRROVRD6NJp6Qzb0Tus@z>

Changelog: https://github.com/DataLab-Platform/DataLab/releases/tag/v1.4.2
Diff: https://github.com/DataLab-Platform/DataLab/compare/v1.4.1...v1.4.2

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/development/python-modules/datalab-platform/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/datalab-platform/default.nix b/pkgs/development/python-modules/datalab-platform/default.nix
index d8704c012d31..20bf579932af 100644
--- a/pkgs/development/python-modules/datalab-platform/default.nix
+++ b/pkgs/development/python-modules/datalab-platform/default.nix
@@ -64,14 +64,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "datalab-platform";
-  version = "1.4.1";
+  version = "1.4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "DataLab-Platform";
     repo = "DataLab";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hbGXTjuSScPgC/nIocIqJWiO5w7DEjCGwh0+iNZTWk0=";
+    hash = "sha256-xkTQDjw4Drzk0YLmabQrzrvihy+/MmVlv+Ha3ufshq8=";
   };
 
   nativeBuildInputs = [
