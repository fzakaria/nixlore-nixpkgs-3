From: "Aaron Bull Schaefer" <aaron@elasticdog.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.ansible2: 2.1.0.0 -> 2.1.1.0
Date: Mon, 01 Aug 2016 21:28:02 +0000
Message-ID: <17437.patch.90c3a3530e4c@nixpkgs.nixlore.dev>
In-Reply-To: <17437@nixpkgs.nixlore.dev>
References: <17437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17437/commits/90c3a3530e4c7ae4ea93169ce6623208a2333d8f
X-GitHub-Login: elasticdog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 06c94b727b5e..381d8c56b845 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -848,13 +848,13 @@ in modules // {
   };
 
   ansible2 = buildPythonPackage rec {
-    version = "2.1.0.0";
+    version = "2.1.1.0";
     name = "ansible-${version}";
     disabled = isPy3k;
 
     src = pkgs.fetchurl {
       url = "http://releases.ansible.com/ansible/${name}.tar.gz";
-      sha256 = "1bfc2xiplpad6f2nwi48y0kps7xqnsll85dlz63cy8k5bysl6d20";
+      sha256 = "12v7smivjz8d2skk5qxl83nmkxqxypjm8b7ld40sjfwj4g0kkrv1";
     };
 
     prePatch = ''
