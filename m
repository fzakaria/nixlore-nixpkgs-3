From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylsl: 1.18.6 -> 1.20.1
Date: Wed, 25 Nov 2026 02:36:47 +0000
Message-ID: <592790.patch.386a937a37d4@nixpkgs.nixlore.dev>
In-Reply-To: <592790@nixpkgs.nixlore.dev>
References: <592790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592790/commits/386a937a37d440bb9c7dd2a53ebe7ed2311937e4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylsl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylsl/default.nix b/pkgs/development/python-modules/pylsl/default.nix
index ec547f591080..f75a294a8b81 100644
--- a/pkgs/development/python-modules/pylsl/default.nix
+++ b/pkgs/development/python-modules/pylsl/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "pylsl";
-  version = "1.18.6";
+  version = "1.20.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "labstreaminglayer";
     repo = "pylsl";
     tag = "v${version}";
-    hash = "sha256-GTuEVjegimwbKAgoVgC44NhvUjQcjVmPTNBh13i1ejE=";
+    hash = "sha256-l8Prhue+EygGU8eyL6pvlWbbI+RxMJAFCaDUl3waCjM=";
   };
 
   postPatch = ''
