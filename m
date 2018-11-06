From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/17] Typo in clone-config
Date: Tue, 06 Nov 2018 12:10:44 +0000
Message-ID: <49821.patch.bac872592c67@nixpkgs.nixlore.dev>
In-Reply-To: <49821@nixpkgs.nixlore.dev>
References: <49821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49821/commits/bac872592c67309907a8f00de80d31c58938e268
X-GitHub-Login: DIzFer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: DIzFer <david@izquierdofernandez.com>
---
 nixos/doc/manual/configuration/profiles/clone-config.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/configuration/profiles/clone-config.xml b/nixos/doc/manual/configuration/profiles/clone-config.xml
index 3ea4065fe45b..87c8b9ee31b6 100644
--- a/nixos/doc/manual/configuration/profiles/clone-config.xml
+++ b/nixos/doc/manual/configuration/profiles/clone-config.xml
@@ -9,6 +9,6 @@
   This profile is used in installer images.
   It provides an editable configuration.nix that imports all the modules that
   were also used when creating the image in the first place.
-  As a result it allow users to edit and rebuild the live-system.
+  As a result it allows users to edit and rebuild the live-system.
  </para>
 </section>
