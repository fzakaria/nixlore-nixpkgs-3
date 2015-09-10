From: "Travis B. Hartwell" <nafai@travishartwell.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] VirtualBox Extension Pack -> 102096.
Date: Thu, 10 Sep 2015 13:04:52 +0000
Message-ID: <9777.patch.33c1755874da@nixpkgs.nixlore.dev>
In-Reply-To: <9777@nixpkgs.nixlore.dev>
References: <9777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9777/commits/33c1755874dab3fd53229625d08b8fa1fd97c906
X-GitHub-Login: travisbhartwell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update VirtualBox Extension Pack Revision to match 5.0.2.
---
 pkgs/applications/virtualization/virtualbox/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
index 532e20b9444e..86f83717320d 100644
--- a/pkgs/applications/virtualization/virtualbox/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/default.nix
@@ -35,7 +35,7 @@ let
   '';
 
   # See https://github.com/NixOS/nixpkgs/issues/672 for details
-  extpackRevision = "101573";
+  extpackRevision = "102096";
   extensionPack = requireFile rec {
     name = "Oracle_VM_VirtualBox_Extension_Pack-${version}-${extpackRevision}.vbox-extpack";
     # IMPORTANT: Hash must be base16 encoded because it's used as an input to
