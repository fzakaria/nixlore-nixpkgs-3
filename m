From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] ! fixup
Date: Wed, 09 Oct 2019 19:08:53 +0000
Message-ID: <70877.patch.55bfbf0f6d18@nixpkgs.nixlore.dev>
In-Reply-To: <70877@nixpkgs.nixlore.dev>
References: <70877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70877/commits/55bfbf0f6d18851256ba75e9ccb1ed6bd95bf9ad
X-GitHub-Login: scalavision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/biology/truvari/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/biology/truvari/default.nix b/pkgs/applications/science/biology/truvari/default.nix
index 018cc47df739..2c90279b627c 100644
--- a/pkgs/applications/science/biology/truvari/default.nix
+++ b/pkgs/applications/science/biology/truvari/default.nix
@@ -1,6 +1,6 @@
 { lib
 , fetchFromGitHub
-, pythonPackages
+, buildPythonPackage
 , pyvcf
 , python-Levenshtein
 , progressbar2
@@ -9,7 +9,7 @@
 , intervaltree
 }:
 
-pythonPackages.buildPythonPackage rec {
+buildPythonPackage rec {
   pname = "truvari";
   version = "1.3.2";
 
