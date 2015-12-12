From: "Jakob Gillich" <jakob@gillich.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virt-manager: 1.2.1 -> 1.3.1
Date: Sat, 12 Dec 2015 18:36:30 +0000
Message-ID: <11662.patch.8da384edad4e@nixpkgs.nixlore.dev>
In-Reply-To: <11662@nixpkgs.nixlore.dev>
References: <11662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11662/commits/8da384edad4e6434b5aff34a88de149ff2928c38
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/virt-manager/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/virt-manager/default.nix b/pkgs/applications/virtualization/virt-manager/default.nix
index 0d54489a1893..d22072f1095f 100644
--- a/pkgs/applications/virtualization/virt-manager/default.nix
+++ b/pkgs/applications/virtualization/virt-manager/default.nix
@@ -9,12 +9,12 @@ with pythonPackages;
 
 buildPythonPackage rec {
   name = "virt-manager-${version}";
-  version = "1.2.1";
+  version = "1.3.1";
   namePrefix = "";
 
   src = fetchurl {
     url = "http://virt-manager.org/download/sources/virt-manager/${name}.tar.gz";
-    sha256 = "1gp6ijrwl6kjs54l395002pc9sblp08p4nqx9zcb9qg5f87aifvl";
+    sha256 = "0lqd9ix7k4jswqzxarnvxfbq6rvpcm8rrc1if86nw67ms1dh2i36";
   };
 
   propagatedBuildInputs =
