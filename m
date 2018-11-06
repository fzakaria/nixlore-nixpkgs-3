From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/17] Update nixos/doc/manual/configuration/profiles/clone-config.xml
Date: Tue, 06 Nov 2018 12:10:39 +0000
Message-ID: <49821.patch.f488a072f9f2@nixpkgs.nixlore.dev>
In-Reply-To: <49821@nixpkgs.nixlore.dev>
References: <49821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49821/commits/f488a072f9f22cb245ede48096b91a22e88d6983
X-GitHub-Login: DIzFer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: DIzFer <david@izquierdofernandez.com>
---
 nixos/doc/manual/configuration/profiles/clone-config.xml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/configuration/profiles/clone-config.xml b/nixos/doc/manual/configuration/profiles/clone-config.xml
index c8d72f0fcd08..3ea4065fe45b 100644
--- a/nixos/doc/manual/configuration/profiles/clone-config.xml
+++ b/nixos/doc/manual/configuration/profiles/clone-config.xml
@@ -6,6 +6,9 @@
          xml:id="sec-profile-clone-config">
  <title>Clone Config</title>
  <para>
-  <emphasis>TBD</emphasis>
+  This profile is used in installer images.
+  It provides an editable configuration.nix that imports all the modules that
+  were also used when creating the image in the first place.
+  As a result it allow users to edit and rebuild the live-system.
  </para>
 </section>
