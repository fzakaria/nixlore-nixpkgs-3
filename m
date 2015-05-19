From: "Daniel Pfile" <daniel@pfile.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Upgrade Ansible to 1.9.1
Date: Tue, 19 May 2015 21:32:32 +0000
Message-ID: <7906.patch.7c9d5eeee528@nixpkgs.nixlore.dev>
In-Reply-To: <7906@nixpkgs.nixlore.dev>
References: <7906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7906/commits/7c9d5eeee528ae64cba72b64bc63867749c5750f
X-GitHub-Login: pfiled
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/ansible/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/system/ansible/default.nix b/pkgs/tools/system/ansible/default.nix
index 284f6cbb3d28..374528872e8e 100644
--- a/pkgs/tools/system/ansible/default.nix
+++ b/pkgs/tools/system/ansible/default.nix
@@ -1,13 +1,13 @@
 { stdenv, fetchurl, pythonPackages, python }:
 
 pythonPackages.buildPythonPackage rec {
-  version = "1.8.4";
+  version = "1.9.1";
   name = "ansible-${version}";
   namePrefix = "";
 
   src = fetchurl {
     url = "http://releases.ansible.com/ansible/ansible-${version}.tar.gz";
-    sha256 = "1hcy4f6l9c23aa05yi4mr0zbqp0c6v5zq4c3dim076yfmfrh8z6k";
+    sha256 = "a6f975d565723765a4d490ff40cede96833a745f38908def4950a0075f1973f5";
   };
 
   prePatch = ''
