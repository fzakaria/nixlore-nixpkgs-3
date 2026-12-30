From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pycontrol4: 2.0.2 -> 2.2.0
Date: Wed, 30 Dec 2026 23:17:57 +0000
Message-ID: <609608.patch.fed60ac4603c@nixpkgs.nixlore.dev>
In-Reply-To: <609608@nixpkgs.nixlore.dev>
References: <609608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609608/commits/fed60ac4603cd9d8d37b42e04d37ed2d201017c0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pycontrol4/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pycontrol4/default.nix b/pkgs/development/python-modules/pycontrol4/default.nix
index 6764e6c293d9..e714bbea9a95 100644
--- a/pkgs/development/python-modules/pycontrol4/default.nix
+++ b/pkgs/development/python-modules/pycontrol4/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "pycontrol4";
-  version = "2.0.2";
+  version = "2.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lawtancool";
     repo = "pyControl4";
     tag = "v${version}";
-    hash = "sha256-4qgyn2ekxo0pjPixfNpRqHE+jgsNQGk9fbESbUTDxMg=";
+    hash = "sha256-zxkYjjJcKCto4NBzvrTOeia202dyDqP3kq/2xZDBqrI=";
   };
 
   build-system = [ setuptools ];
