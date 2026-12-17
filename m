From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.textfsm: 2.1.1 -> 2.1.2
Date: Thu, 17 Dec 2026 07:48:10 +0000
Message-ID: <603559.patch.037107d06f88@nixpkgs.nixlore.dev>
In-Reply-To: <603559@nixpkgs.nixlore.dev>
References: <603559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603559/commits/037107d06f88ccd99a78c501222cd1bd923c5328
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/textfsm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/textfsm/default.nix b/pkgs/development/python-modules/textfsm/default.nix
index 49d8b91fe140..4ee77d1a86bb 100644
--- a/pkgs/development/python-modules/textfsm/default.nix
+++ b/pkgs/development/python-modules/textfsm/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "textfsm";
-  version = "2.1.1";
+  version = "2.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "textfsm";
     tag = "v${version}";
-    hash = "sha256-24jQQ3Y6v2G+bQLMGgL5dSK9nYjHLYpCqiyUgze7NKc=";
+    hash = "sha256-+dJnzZHEe+1X4mPEurpshVnJ0kwu/wEbV1bN6O2bThE=";
   };
 
   build-system = [ setuptools ];
