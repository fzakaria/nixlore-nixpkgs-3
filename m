From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sparse: 0.18.0 -> 0.19.3
Date: Mon, 21 Dec 2026 09:24:54 +0000
Message-ID: <605398.patch.64352babb379@nixpkgs.nixlore.dev>
In-Reply-To: <605398@nixpkgs.nixlore.dev>
References: <605398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605398/commits/64352babb3791373164746e66b306cd1eeb8b4b4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pydata/sparse/compare/0.18.0...0.19.3

Changelog: https://sparse.pydata.org/en/stable/changelog.html
---
 pkgs/development/python-modules/sparse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sparse/default.nix b/pkgs/development/python-modules/sparse/default.nix
index 2693af7d471e..15f4b36d7e1d 100644
--- a/pkgs/development/python-modules/sparse/default.nix
+++ b/pkgs/development/python-modules/sparse/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "sparse";
-  version = "0.18.0";
+  version = "0.19.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pydata";
     repo = "sparse";
     tag = finalAttrs.version;
-    hash = "sha256-HHZ47TAgNbEEZj1sEe85yQRleW4Un2wfwQyFp4BPCbI=";
+    hash = "sha256-B2i5hf2AMSfyGJ1DHh8/Gej6LS+2lNY7rgVil5/USuM=";
   };
 
   build-system = [
