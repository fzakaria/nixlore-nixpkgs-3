From: "Graham Christensen" <graham.christensen@target.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] Fixup typo
Date: Thu, 21 Sep 2017 06:10:35 +0000
Message-ID: <29628.patch.0d07dbe6a1de@nixpkgs.nixlore.dev>
In-Reply-To: <29628@nixpkgs.nixlore.dev>
References: <29628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29628/commits/0d07dbe6a1de443404575be4522b2def2e868ef5
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/vm/linuxkit-builder/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/vm/linuxkit-builder/default.nix b/pkgs/build-support/vm/linuxkit-builder/default.nix
index c71ef950667a..f66d3e5bc548 100644
--- a/pkgs/build-support/vm/linuxkit-builder/default.nix
+++ b/pkgs/build-support/vm/linuxkit-builder/default.nix
@@ -372,7 +372,7 @@ stage2Init = let
     cat <<-EOF > $DIR/finish-setup.sh
       #!/bin/sh
       cat <<EOI
-      1. Add the following to /etc/nix/nix.conf:
+      1. Add the following to /etc/nix/machines:
 
         nix-linuxkit x86_64-linux $DIR/keys/client $CPUS 1 $FEATURES
 
