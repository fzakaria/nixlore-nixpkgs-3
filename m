From: =?utf-8?q?Miguel_Madrid_Menc=C3=ADa?= <mimadrid@ucm.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-cola: 2.11 -> 3.0
Date: Wed, 27 Dec 2017 22:01:27 +0000
Message-ID: <33117.patch.e8207876a526@nixpkgs.nixlore.dev>
In-Reply-To: <33117@nixpkgs.nixlore.dev>
References: <33117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33117/commits/e8207876a52641a8064ec5d9577ed720cefaa6c0
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-and-tools/git-cola/default.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/git-and-tools/git-cola/default.nix b/pkgs/applications/version-management/git-and-tools/git-cola/default.nix
index 8e3c6b8d9d02..31504d542d26 100644
--- a/pkgs/applications/version-management/git-and-tools/git-cola/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git-cola/default.nix
@@ -4,13 +4,13 @@ let
   inherit (pythonPackages) buildPythonApplication pyqt4 sip pyinotify python mock;
 in buildPythonApplication rec {
   name = "git-cola-${version}";
-  version = "2.11";
+  version = "3.0";
 
   src = fetchFromGitHub {
     owner = "git-cola";
     repo = "git-cola";
     rev = "v${version}";
-    sha256 = "1prv8ib9jdkj5rgixj3hvkivwmbz5xvh8bmllrb1sb301yzi1s0g";
+    sha256 = "0jc360agrlhp1w9i725ffksvc6v95jnzzppjvza7ssip65gplrkx";
   };
 
   buildInputs = [ git gettext ];
