From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-rpm-spec: 0.18.0 -> 0.19.0
Date: Mon, 14 Dec 2026 04:10:03 +0000
Message-ID: <602176.patch.566b7db0e738@nixpkgs.nixlore.dev>
In-Reply-To: <602176@nixpkgs.nixlore.dev>
References: <602176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602176/commits/566b7db0e738b253ccd173814118018112c8c4d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-rpm-spec/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-rpm-spec/default.nix b/pkgs/development/python-modules/python-rpm-spec/default.nix
index 94824525cad7..c1aa89e02b46 100644
--- a/pkgs/development/python-modules/python-rpm-spec/default.nix
+++ b/pkgs/development/python-modules/python-rpm-spec/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-rpm-spec";
-  version = "0.18.0";
+  version = "0.19.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bkircher";
     repo = "python-rpm-spec";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-k6hVgSF/07a2WvGN9GOokFSuyx5i+5owx1xQdLSQhwI=";
+    hash = "sha256-868CyENTD90ZjVLK2rtW9rylxjmCg24bCga29rbYPR8=";
   };
 
   build-system = [ flit-core ];
