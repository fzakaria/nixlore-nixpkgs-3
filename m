From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/33] python3Packages.hpccm: 26.1.0 -> 26.5.0
Date: Mon, 28 Dec 2026 03:58:27 +0000
Message-ID: <608339.patch.ca8cfa11b16c@nixpkgs.nixlore.dev>
In-Reply-To: <608339@nixpkgs.nixlore.dev>
References: <608339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608339/commits/ca8cfa11b16c4f977209b125ab83455239638523
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228035827.8VcuQhoPOEHbrvz7H7eeKTAsgYnta_rvosPbsrGdbck@z>

Assisted-by: Freehand (OpenAI gpt-6.3-astra)
---
 pkgs/development/python-modules/hpccm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hpccm/default.nix b/pkgs/development/python-modules/hpccm/default.nix
index 5c3d2a23a176..413acb86cf26 100644
--- a/pkgs/development/python-modules/hpccm/default.nix
+++ b/pkgs/development/python-modules/hpccm/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "hpccm";
-  version = "26.1.0";
+  version = "26.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "hpc-container-maker";
     tag = "v${version}";
-    hash = "sha256-ITmq031/I4nKU4te9hio/H03Kz1IAfqTejDWUfsGL+g=";
+    hash = "sha256-VH5hA9VEOfuUgvQG0aAdyvLslRkg3KV6wlzWnCQhGKE=";
   };
 
   build-system = [ setuptools ];
