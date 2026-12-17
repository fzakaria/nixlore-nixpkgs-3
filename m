From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.persist-queue: 1.1.0 -> 1.1.1
Date: Thu, 17 Dec 2026 19:16:01 +0000
Message-ID: <603895.patch.376d3f7b6e6e@nixpkgs.nixlore.dev>
In-Reply-To: <603895@nixpkgs.nixlore.dev>
References: <603895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603895/commits/376d3f7b6e6ef1d047fb03ca3ac79d6a5b57a147
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217191601.fE2DZWZYziUJ_qBatDO5_k1mTjWr7NBWVzuQXMUw4_c@z>

---
 pkgs/development/python-modules/persist-queue/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/persist-queue/default.nix b/pkgs/development/python-modules/persist-queue/default.nix
index 41aff20516e1..d8369a542ac1 100644
--- a/pkgs/development/python-modules/persist-queue/default.nix
+++ b/pkgs/development/python-modules/persist-queue/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "persist-queue";
-  version = "1.1.0";
+  version = "1.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "peter-wangxu";
     repo = "persist-queue";
     tag = "v${version}";
-    hash = "sha256-8LtXTpwAk71sjxvZudwk+4P4ohlWC0zagr5F8PTkTwk=";
+    hash = "sha256-Et8sn0AFD2zbBAqtEWOgh3Winoe3R7rdVmYUmnUpU64=";
   };
 
   build-system = [ setuptools ];
